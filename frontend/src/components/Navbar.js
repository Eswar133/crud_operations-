import React from 'react';
import { useNavigate } from 'react-router-dom';
import { authService } from '../services/authService';

const Navbar = ({ user }) => {
  const navigate = useNavigate();

  const handleLogout = () => {
    authService.logout();
    navigate('/login');
  };

  return (
    <nav className="navbar">
      <div className="navbar-content">
        <h1>📋 Task Manager</h1>
        <div className="navbar-links">
          {user ? (
            <>
              <span className="user-info">
                👤 {user.name} ({user.role})
              </span>
              <a href="/dashboard">Dashboard</a>
              <button className="btn btn-secondary" onClick={handleLogout}>
                Logout
              </button>
            </>
          ) : (
            <>
              <a href="/login">Login</a>
              <a href="/register">Register</a>
            </>
          )}
        </div>
      </div>
    </nav>
  );
};

export default Navbar;
