import React, { useState, useEffect } from 'react';
import { taskService } from '../services/authService';
import Alert from './Alert';

const TaskList = ({ onEdit, onRefresh }) => {
  const [tasks, setTasks] = useState([]);
  const [loading, setLoading] = useState(true);
  const [alert, setAlert] = useState(null);
  const [filters, setFilters] = useState({
    status: '',
    priority: '',
  });

  useEffect(() => {
    fetchTasks();
  }, [filters, onRefresh]);

  const fetchTasks = async () => {
    setLoading(true);
    try {
      const queryParams = {};
      if (filters.status) queryParams.status = filters.status;
      if (filters.priority) queryParams.priority = filters.priority;

      const response = await taskService.getTasks(queryParams);
      setTasks(response.tasks);
    } catch (error) {
      setAlert({
        type: 'error',
        message: error.response?.data?.message || 'Failed to fetch tasks',
      });
    } finally {
      setLoading(false);
    }
  };

  const handleDelete = async (id) => {
    if (window.confirm('Are you sure you want to delete this task?')) {
      try {
        await taskService.deleteTask(id);
        setAlert({
          type: 'success',
          message: 'Task deleted successfully!',
        });
        fetchTasks();
      } catch (error) {
        setAlert({
          type: 'error',
          message: error.response?.data?.message || 'Failed to delete task',
        });
      }
    }
  };

  const handleFilterChange = (e) => {
    const { name, value } = e.target;
    setFilters((prev) => ({
      ...prev,
      [name]: value,
    }));
  };

  const getPriorityColor = (priority) => {
    switch (priority) {
      case 'high':
        return '#dc3545';
      case 'medium':
        return '#ffc107';
      case 'low':
        return '#28a745';
      default:
        return '#999';
    }
  };

  const getStatusBadge = (status) => {
    const statusMap = {
      pending: '⏳ Pending',
      'in-progress': '🔄 In Progress',
      completed: '✅ Completed',
    };
    return statusMap[status] || status;
  };

  if (loading) {
    return <div className="loading">Loading tasks...</div>;
  }

  return (
    <div className="card">
      <Alert
        message={alert?.message}
        type={alert?.type}
        onClose={() => setAlert(null)}
      />

      <h2 className="card-title">📝 My Tasks</h2>

      <div style={{ display: 'flex', gap: '10px', marginBottom: '15px' }}>
        <select
          name="status"
          value={filters.status}
          onChange={handleFilterChange}
          style={{ flex: 1 }}
        >
          <option value="">All Status</option>
          <option value="pending">Pending</option>
          <option value="in-progress">In Progress</option>
          <option value="completed">Completed</option>
        </select>

        <select
          name="priority"
          value={filters.priority}
          onChange={handleFilterChange}
          style={{ flex: 1 }}
        >
          <option value="">All Priority</option>
          <option value="low">Low</option>
          <option value="medium">Medium</option>
          <option value="high">High</option>
        </select>

        <button className="btn btn-primary" onClick={fetchTasks}>
          🔄 Refresh
        </button>
      </div>

      {tasks.length === 0 ? (
        <div className="empty-state">
          <h3>No tasks found</h3>
          <p>Create a new task to get started!</p>
        </div>
      ) : (
        <table className="table">
          <thead>
            <tr>
              <th>Title</th>
              <th>Priority</th>
              <th>Status</th>
              <th>Due Date</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            {tasks.map((task) => (
              <tr key={task._id}>
                <td>{task.title}</td>
                <td>
                  <span
                    style={{
                      color: getPriorityColor(task.priority),
                      fontWeight: 'bold',
                    }}
                  >
                    {task.priority.toUpperCase()}
                  </span>
                </td>
                <td>{getStatusBadge(task.status)}</td>
                <td>
                  {task.dueDate
                    ? new Date(task.dueDate).toLocaleDateString()
                    : 'N/A'}
                </td>
                <td>
                  <div className="table-actions">
                    <button
                      className="btn btn-secondary"
                      onClick={() => onEdit(task)}
                    >
                      ✏️ Edit
                    </button>
                    <button
                      className="btn btn-danger"
                      onClick={() => handleDelete(task._id)}
                    >
                      🗑️ Delete
                    </button>
                  </div>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      )}
    </div>
  );
};

export default TaskList;
