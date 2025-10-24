const express = require('express');
const http = require('http');
const socketIo = require('socket.io');
const path = require('path');

const app = express();
const server = http.createServer(app);
const io = socketIo(server);

const PORT = process.env.PORT || 3000;

// Serve static files
app.use(express.static('.'));

// Routes
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'executive-dashboard.html'));
});

app.get('/api/health', (req, res) => {
    res.json({ 
        status: 'healthy', 
        timestamp: new Date().toISOString(),
        service: 'executive-analytics-dashboard'
    });
});

// WebSocket for real-time updates
io.on('connection', (socket) => {
    console.log('Client connected to executive dashboard');
    
    socket.on('disconnect', () => {
        console.log('Client disconnected from executive dashboard');
    });
    
    // Send periodic updates
    setInterval(() => {
        socket.emit('dashboard-update', {
            timestamp: new Date().toISOString(),
            metrics: {
                activeUsers: Math.floor(Math.random() * 100),
                systemHealth: Math.floor(Math.random() * 100),
                performanceScore: Math.floor(Math.random() * 100)
            }
        });
    }, 5000);
});

server.listen(PORT, () => {
    console.log(`Executive Analytics Dashboard running on port ${PORT}`);
});
