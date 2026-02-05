import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { taskService } from '../services/authService';
import Alert from './Alert';

const TaskForm = ({ task = null, onSuccess }) => {
  const navigate = useNavigate();
  const [formData, setFormData] = useState(
    task || {
      title: '',
      description: '',
      priority: 'medium',
      dueDate: '',
      status: 'pending',
    }
  );
  const [loading, setLoading] = useState(false);
  const [alert, setAlert] = useState(null);

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFormData((prev) => ({
      ...prev,
      [name]: value,
    }));
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setLoading(true);

    try {
      if (task?._id) {
        await taskService.updateTask(task._id, formData);
        setAlert({
          type: 'success',
          message: 'Task updated successfully!',
        });
      } else {
        await taskService.createTask(formData);
        setAlert({
          type: 'success',
          message: 'Task created successfully!',
        });
      }
      setTimeout(() => {
        onSuccess?.();
      }, 1000);
    } catch (error) {
      setAlert({
        type: 'error',
        message: error.response?.data?.message || 'Failed to save task',
      });
    } finally {
      setLoading(false);
    }
  };

  return (
    <>
      <Alert
        message={alert?.message}
        type={alert?.type}
        onClose={() => setAlert(null)}
      />
      <form onSubmit={handleSubmit} className="card">
        <h2 className="card-title">{task ? 'Edit Task' : 'Create New Task'}</h2>

        <div className="form-group">
          <label htmlFor="title">Title *</label>
          <input
            type="text"
            id="title"
            name="title"
            value={formData.title}
            onChange={handleChange}
            placeholder="Enter task title"
            required
          />
        </div>

        <div className="form-group">
          <label htmlFor="description">Description</label>
          <textarea
            id="description"
            name="description"
            value={formData.description}
            onChange={handleChange}
            placeholder="Enter task description"
            rows="4"
          />
        </div>

        <div className="form-group">
          <label htmlFor="priority">Priority</label>
          <select
            id="priority"
            name="priority"
            value={formData.priority}
            onChange={handleChange}
          >
            <option value="low">Low</option>
            <option value="medium">Medium</option>
            <option value="high">High</option>
          </select>
        </div>

        {task && (
          <div className="form-group">
            <label htmlFor="status">Status</label>
            <select
              id="status"
              name="status"
              value={formData.status}
              onChange={handleChange}
            >
              <option value="pending">Pending</option>
              <option value="in-progress">In Progress</option>
              <option value="completed">Completed</option>
            </select>
          </div>
        )}

        <div className="form-group">
          <label htmlFor="dueDate">Due Date</label>
          <input
            type="date"
            id="dueDate"
            name="dueDate"
            value={formData.dueDate}
            onChange={handleChange}
          />
        </div>

        <button
          type="submit"
          className="btn btn-primary"
          disabled={loading}
        >
          {loading ? 'Saving...' : task ? 'Update Task' : 'Create Task'}
        </button>
      </form>
    </>
  );
};

export default TaskForm;
