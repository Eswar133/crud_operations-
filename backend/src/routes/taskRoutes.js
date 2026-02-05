const express = require('express');
const { body } = require('express-validator');
const {
  createTask,
  getTasks,
  getTaskById,
  updateTask,
  deleteTask,
} = require('../controllers/taskController');
const { auth, authorize } = require('../middleware/auth');

const router = express.Router();

// All task routes require authentication
router.use(auth);

// @route   POST /api/v1/tasks
// @desc    Create a new task
router.post(
  '/',
  [
    body('title').trim().isLength({ min: 3 }).withMessage('Title must be at least 3 characters'),
    body('description').optional().trim().isLength({ max: 500 }).withMessage('Description max 500 characters'),
    body('priority').optional().isIn(['low', 'medium', 'high']).withMessage('Invalid priority'),
    body('dueDate').optional().isISO8601().withMessage('Invalid date format'),
  ],
  createTask
);

// @route   GET /api/v1/tasks
// @desc    Get all tasks
router.get('/', getTasks);

// @route   GET /api/v1/tasks/:id
// @desc    Get a single task
router.get('/:id', getTaskById);

// @route   PUT /api/v1/tasks/:id
// @desc    Update a task
router.put(
  '/:id',
  [
    body('title').optional().trim().isLength({ min: 3 }).withMessage('Title must be at least 3 characters'),
    body('description').optional().trim().isLength({ max: 500 }).withMessage('Description max 500 characters'),
    body('status').optional().isIn(['pending', 'in-progress', 'completed']).withMessage('Invalid status'),
    body('priority').optional().isIn(['low', 'medium', 'high']).withMessage('Invalid priority'),
    body('dueDate').optional().isISO8601().withMessage('Invalid date format'),
  ],
  updateTask
);

// @route   DELETE /api/v1/tasks/:id
// @desc    Delete a task
router.delete('/:id', deleteTask);

module.exports = router;
