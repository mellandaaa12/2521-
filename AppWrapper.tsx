import React, { useState } from 'react';
import App from './App';
import WarningPopup from './components/WarningPopup';
import SecondWarningPopup from './components/SecondWarningPopup';

const AppWrapper: React.FC = () => {
  const [showPopup, setShowPopup] = useState(true);
  const [showSecondPopup, setShowSecondPopup] = useState(false);

  const handleFirstDismiss = () => {
    setShowPopup(false);
    setShowSecondPopup(true);
  };

  const handleSecondDismiss = () => {
    setShowSecondPopup(false);
  };

  const isAnyPopupVisible = showPopup || showSecondPopup;

  return (
    <div style={{ position: 'relative', height: '100vh' }}>
      <div style={{
        filter: isAnyPopupVisible ? 'blur(5px)' : 'none',
        height: '100%',
        overflow: isAnyPopupVisible ? 'hidden' : 'auto'
      }}>
        <App />
      </div>
      {showPopup && <WarningPopup onDismiss={handleFirstDismiss} />}
      {showSecondPopup && <SecondWarningPopup onDismiss={handleSecondDismiss} />}
    </div>
  );
};

export default AppWrapper;
