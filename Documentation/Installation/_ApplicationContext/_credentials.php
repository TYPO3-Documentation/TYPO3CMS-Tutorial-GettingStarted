<?php

defined('TYPO3') or die();
$customChanges = [
  'BE' => [
    'installToolPassword' => '<hash of the install tool password>',
  ],
  'DB' => [
    'Connections' => [
      'Default' => [
        'dbname' => 'my_db',
        'host' => 'localhost',
        'password' => '<secure password>',
        'user' => 'my_db_user',
      ],
    ],
  ],
  'SYS' => [
    'encryptionKey' => 'replace with generated encryption key',
  ],
];
