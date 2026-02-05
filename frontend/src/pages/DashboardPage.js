import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import TaskForm from '../components/TaskForm';
import TaskList from '../components/TaskList';

const DashboardPage = ({ user }) => {
  const navigate = useNavigate();
  const [editingTask, setEditingTask] = useState(null);
  const [refreshTrigger, setRefreshTrigger] = useState(0);

  if (!user) {
    navigate('/login');
    return null;
  }

  const handleTaskSuccess = () => {
    setEditingTask(null);
    setRefreshTrigger((prev) => prev + 1);
  };

  const handleEditTask = (task) => {
    setEditingTask(task);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  return (
    <div className="container">
      <div style={{ marginTop: '20px' }}>
        <h1>Welcome, {user.name}! 👋</h1>
        <p>Manage your tasks efficiently</p>

        {editingTask && (
          <TaskForm
            task={editingTask}
            onSuccess={handleTaskSuccess}
          />
        )}

        <TaskForm
          task={null}
          onSuccess={handleTaskSuccess}
        />

        <TaskList
          onEdit={handleEditTask}
          onRefresh={refreshTrigger}
        />
      </div>
    </div>
  );
};

export default DashboardPage;
