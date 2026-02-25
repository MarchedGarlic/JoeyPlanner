import { useAuth } from '../context/AuthContext';
import './Dashboard.css';

export default function Dashboard() {
  const { user, logout } = useAuth();

  return (
    <div className="dashboard">
      <header className="dashboard-header">
        <h1>JoeyPlanner</h1>
        <div className="header-right">
          <span className="welcome-text">Welcome, {user?.username}!</span>
          <button onClick={logout} className="logout-button">
            Sign Out
          </button>
        </div>
      </header>

      <main className="dashboard-main">
        <div className="placeholder-content">
          <h2>Your Weekly Planner</h2>
          <p>Your planner will appear here. Stay tuned!</p>
        </div>
      </main>
    </div>
  );
}
