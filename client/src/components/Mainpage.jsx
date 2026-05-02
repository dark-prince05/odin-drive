import { CloudUpload } from "lucide-react";

export const Mainpage = () => {
  return (
    <div>
      <h1 className="">Odin Drive</h1>
      <p>Welcome to Odin drive a place to store files</p>

      <CloudUpload />
      <div>To get started first create a account</div>
      <button type="button">Login</button>
      <button type="button">Sign up</button>

    </div>
  );
};
