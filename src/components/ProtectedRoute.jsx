import {Navigate} from "react-router-dom";
import {useSession} from "../context/SessionContext.jsx";

export default function ProtectedRoute({children}) {
    const {session} = useSession();

    if(!session) {
        return <Navigate to="/login" replace />;
    }

    return children;
}