import ReactDOM from 'react-dom/client';
import App from './App';
import './styles.css';

// Capture before editor handlers so the menu stays disabled throughout the app.
window.addEventListener('contextmenu', event => event.preventDefault(), { capture: true });

ReactDOM.createRoot(document.getElementById('root')!).render(<App />);
