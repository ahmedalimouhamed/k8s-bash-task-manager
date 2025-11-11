async function fetchData(){
    try{
        const response = await fetch('/api/data');
        const data = await response.json();
        document.getElementById('data').innerHTML = `
            <strong>Visits:</strong> ${data.visits}<br>
            <strong>Message:</strong> ${data.message}<br>
            <strong>Environment:</strong> ${data.environment}
        `;
    }catch(error){
        document.getElementById('data').innerHTML = 'Error fetching data';
    }
}

fetchData();