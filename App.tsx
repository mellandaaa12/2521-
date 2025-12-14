import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import { AuthProvider, useAuth } from './contexts/AuthContext';
import { SupabaseSetupGuide } from './components/SupabaseSetupGuide';
import { isSupabaseConfigured } from './services/supabase';
import LandingPage from './pages/LandingPage';
import LoginPage from './pages/LoginPage';
import RegisterPage from './pages/RegisterPage';
import AboutPage from './pages/AboutPage';
import FeaturesPage from './pages/FeaturesPage';
import HelpPage from './pages/HelpPage';
import PageAs from './pages/PageAs';
import RegisterTeacher from './pages/RegisterTeacher';
import RegisterStudent from './pages/RegisterStudent';
import StudentDashboard from './pages/StudentDashboard';
import TeacherDashboard from './pages/TeacherDashboard';
import TeacherProfile from './pages/TeacherProfile';
import TeacherEditProfile from './pages/TeacherEditProfile';
import TeacherNotification from './pages/TeacherNotification';
import TeacherMyClass from './pages/TeacherMyClass';
import TeacherClassDetail from './pages/TeacherClassDetail';
import TeacherCreateMaterial from './pages/TeacherCreateMaterial';
import TeacherCreateClass from './pages/TeacherCreateClass';
import TeacherLeaderboard from './pages/TeacherLeaderboard';
import TeacherNotes from './pages/TeacherNotes';
import TeacherClassList from './pages/TeacherClassList';
import TeacherCreateQuizMultipleChoice from './pages/TeacherCreateQuizMultipleChoice';
import TeacherCreateQuizEssay from './pages/TeacherCreateQuizEssay';
import TeacherQuizDetail from './pages/TeacherQuizDetail';
import TeacherEditQuiz from './pages/TeacherEditQuiz';
import TeacherMaterialDetail from './pages/TeacherMaterialDetail';
import TeacherEditMaterial from './pages/TeacherEditMaterial';
import StudentMaterialDetail from './pages/StudentMaterialDetail';
import StudentNotes from './pages/StudentNotes';
import StudentMyClass from './pages/StudentMyClass';
import StudentProfile from './pages/StudentProfile';
import StudentEditProfile from './pages/StudentEditProfile';
import StudentNotifications from './pages/StudentNotifications';
import StudentClassDetail from './pages/StudentClassDetail';
import StudentQuiz from './pages/StudentQuiz';
import StudentQuizHistory from './pages/StudentQuizHistory';
import StudentMaterial from './pages/StudentMaterial';
import StudentQuizGame from './pages/StudentQuizGame';
import StudentLeaderboard from './pages/StudentLeaderboard';
import TestUploadPreview from './pages/TestUploadPreview';
import SupabaseDebug from './pages/SupabaseDebug';
import { CheckAccounts } from './components/CheckAccounts';
import { DebugLogin } from './components/DebugLogin';

function LoadingScreen() {
  return (
    <div style={{
      display: 'flex',
      justifyContent: 'center',
      alignItems: 'center',
      height: '100vh',
      background: '#4fb6e1',
      fontFamily: '"Pixelify Sans", Helvetica',
      color: 'white',
      fontSize: '24px'
    }}>
      <div style={{ textAlign: 'center' }}>
        <div style={{ marginBottom: '20px' }}>
          <img 
            src="https://cdn.animaapp.com/projects/6912d090abb858259c35f7fd/releases/6915a865c0422bf1a4a5dd75/img/puzzle-piece-24.svg" 
            alt="Queez Logo"
            style={{ width: '80px', height: '80px' }}
          />
        </div>
        <div>Loading Queez Platform...</div>
      </div>
    </div>
  );
}

function AppRoutes() {
  const { loading } = useAuth();

  if (loading) {
    return <LoadingScreen />;
  }

  return (
    <Routes>
      <Route path="/" element={<LandingPage />} />
      <Route path="/preview_page.html" element={<LandingPage />} />
      <Route path="/login" element={<LoginPage />} />
      <Route path="/register" element={<RegisterPage />} />
      <Route path="/about" element={<AboutPage />} />
      <Route path="/features" element={<FeaturesPage />} />
      <Route path="/help" element={<HelpPage />} />
      <Route path="/page-as" element={<PageAs />} />
      <Route path="/register-teacher" element={<RegisterTeacher />} />
      <Route path="/register-student" element={<RegisterStudent />} />
      <Route path="/student/dashboard" element={<StudentDashboard />} />
      <Route path="/teacher/dashboard" element={<TeacherDashboard />} />
      <Route path="/dashboard-student" element={<StudentDashboard />} />
      <Route path="/dashboard-teacher" element={<TeacherDashboard />} />
      <Route path="/teacher/profile" element={<TeacherProfile />} />
      <Route path="/teacher/edit-profile" element={<TeacherEditProfile />} />
      <Route path="/teacher/notifications" element={<TeacherNotification />} />
      <Route path="/teacher/my-class" element={<TeacherMyClass />} />
      <Route path="/teacher/class/:classId" element={<TeacherClassDetail />} />
      <Route path="/teacher/class-detail" element={<TeacherClassDetail />} />
      <Route path="/teacher/create-material" element={<TeacherCreateMaterial />} />
      <Route path="/teacher/create-class" element={<TeacherCreateClass />} />
      <Route path="/teacher/leaderboard" element={<TeacherLeaderboard />} />
      <Route path="/teacher/notes" element={<TeacherNotes />} />
      <Route path="/teacher/class-list" element={<TeacherClassList />} />
      <Route path="/teacher/create-quiz-multiple-choice" element={<TeacherCreateQuizMultipleChoice />} />
      <Route path="/teacher/create-quiz-essay" element={<TeacherCreateQuizEssay />} />
      <Route path="/teacher/quiz/:quizId" element={<TeacherQuizDetail />} />
      <Route path="/teacher/quiz-detail" element={<TeacherQuizDetail />} />
      <Route path="/teacher/edit-quiz/:quizId" element={<TeacherEditQuiz />} />
      <Route path="/teacher/material/:materialId" element={<TeacherMaterialDetail />} />
      <Route path="/teacher/material-detail" element={<TeacherMaterialDetail />} />
      <Route path="/teacher/edit-material/:materialId" element={<TeacherEditMaterial />} />
      <Route path="/student/notes" element={<StudentNotes />} />
      <Route path="/student/my-class" element={<StudentMyClass />} />
      <Route path="/student/profile" element={<StudentProfile />} />
      <Route path="/student/edit-profile" element={<StudentEditProfile />} />
      <Route path="/student/notifications" element={<StudentNotifications />} />
      <Route path="/student/class/:classId" element={<StudentClassDetail />} />
      <Route path="/student/class-detail" element={<StudentClassDetail />} />
      <Route path="/student/quiz/:quizId" element={<StudentQuiz />} />
      <Route path="/student/quiz-history/:quizId" element={<StudentQuizHistory />} />
      <Route path="/student/material/:materialId" element={<StudentMaterialDetail />} />
      <Route path="/student/quiz-game/:quizId" element={<StudentQuizGame />} />
      <Route path="/student-leaderboard/:quizId" element={<StudentLeaderboard />} />
      <Route path="/test-upload-preview" element={<TestUploadPreview />} />
      <Route path="/check-accounts" element={<CheckAccounts />} />
      <Route path="/debug-login" element={<DebugLogin />} />
      <Route path="/supabase-debug" element={<SupabaseDebug />} />
      <Route path="*" element={<LandingPage />} />
    </Routes>
  );
}

export default function App() {
  // Check if Supabase is configured
  if (!isSupabaseConfigured()) {
    return <SupabaseSetupGuide />;
  }

  return (
    <AuthProvider>
      <Router>
        <AppRoutes />
      </Router>
    </AuthProvider>
  );
}