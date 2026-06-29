const express = require('express');
const bodyParser = require('body-parser');
const { exec } = require('child_process');
const fs = require('fs');
const path = require('path');
const os = require('os');

const app = express();
const PORT = 3000;

app.use(bodyParser.json({ limit: '10mb' }));

// Test cases database (in production, fetch from database)
const testCases = {
  1: [ // Two Sum
    { input: '[2,7,11,15]\n9', expected: '[0,1]' },
    { input: '[3,2,4]\n6', expected: '[1,2]' }
  ],
  2: [ // Reverse String
    { input: 'hello', expected: 'olleh' },
    { input: 'world', expected: 'dlrow' }
  ],
  3: [ // Palindrome Check
    { input: 'racecar', expected: 'true' },
    { input: 'hello', expected: 'false' }
  ]
};

app.post('/execute', async (req, res) => {
  const { code, language, problem_id } = req.body;

  if (!code || !language) {
    return res.status(400).json({ error: 'Missing code or language' });
  }

  // Validate code size
  if (code.length > 10000) {
    return res.status(400).json({ error: 'Code exceeds 10KB limit' });
  }

  const startTime = Date.now();

  try {
    // Create temporary file
    const tempDir = fs.mkdtempSync(path.join(os.tmpdir(), 'code-'));
    const extension = getFileExtension(language);
    const codeFile = path.join(tempDir, `code${extension}`);
    
    fs.writeFileSync(codeFile, code);

    // Execute code
    const result = await executeCode(language, codeFile, tempDir);
    const executionTime = (Date.now() - startTime) / 1000;

    // Check correctness if problem_id provided
    let correct = false;
    if (problem_id && testCases[problem_id]) {
      correct = checkTestCases(result.output, testCases[problem_id]);
    }

    // Cleanup
    fs.rmSync(tempDir, { recursive: true, force: true });

    res.json({
      output: result.output,
      error: result.error,
      execution_time: executionTime,
      status: result.status,
      correct: correct
    });

  } catch (error) {
    res.status(500).json({
      error: error.message,
      status: 'error'
    });
  }
});

function getFileExtension(language) {
  const extensions = {
    python: '.py',
    javascript: '.js',
    cpp: '.cpp',
    java: '.java'
  };
  return extensions[language] || '.txt';
}

function executeCode(language, codeFile, tempDir) {
  return new Promise((resolve) => {
    let command;

    switch (language) {
      case 'python':
        command = `python3 ${codeFile}`;
        break;
      case 'javascript':
        command = `node ${codeFile}`;
        break;
      case 'cpp':
        const outputFile = path.join(tempDir, 'program');
        command = `g++ ${codeFile} -o ${outputFile} && ${outputFile}`;
        break;
      case 'java':
        command = `javac ${codeFile} && java -cp ${tempDir} code`;
        break;
      default:
        return resolve({
          output: '',
          error: `Unsupported language: ${language}`,
          status: 'error'
        });
    }

    // Execute with timeout
    const child = exec(command, {
      timeout: 2000,
      maxBuffer: 1024 * 1024, // 1MB
      cwd: tempDir
    }, (error, stdout, stderr) => {
      if (error) {
        if (error.killed) {
          resolve({
            output: stdout,
            error: 'Execution timeout (2s limit)',
            status: 'timeout'
          });
        } else {
          resolve({
            output: stdout,
            error: stderr || error.message,
            status: 'error'
          });
        }
      } else {
        resolve({
          output: stdout,
          error: stderr,
          status: 'success'
        });
      }
    });
  });
}

function checkTestCases(output, testCases) {
  // Simple output matching (in production, use more sophisticated checking)
  const cleanOutput = output.trim();
  
  for (const testCase of testCases) {
    if (cleanOutput.includes(testCase.expected)) {
      return true;
    }
  }
  
  return false;
}

app.get('/health', (req, res) => {
  res.json({ status: 'healthy' });
});

app.listen(PORT, () => {
  console.log(`Code executor running on port ${PORT}`);
});
