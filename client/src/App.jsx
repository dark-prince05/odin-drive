import { Route, Routes } from "react-router-dom";
import { Mainpage } from "./components/Mainpage";
import { Login } from "./components/Login";

export const App = () => {
  return (
    <Routes>
      <Route path="/" element={<Mainpage />} />
      <Route path="/login" element={<Login />} />
    </Routes>
  );
};
