window.addEventListener('message', (event) => {
    const data = event.data;

    if (data.type == 'position') {
        document.getElementById('heading-output').textContent = Math.round(data.heading)
        document.getElementById('pos-x-output').textContent = Math.round(data.x) 
        document.getElementById('pos-y-output').textContent = Math.round(data.y)
        document.getElementById('pos-z-output').textContent = Math.round(data.z)
    }

    if (data.type === 'ping') {
        let isAxios = true
        if (isAxios) {
            axios.post(`https://${GetParentResourceName()}/pong`, {
                foo:'bar'
            }).then(res => console.log(JSON.stringify(res.data)))

        } else {
            fetch(`https://${GetParentResourceName()}/pong`, {
                method:'POST',
                headers: {
                    'Content-Type':'application/json; charset=UTF-8'
                },
                body: JSON.stringify({
                    foo: 'bar'
                })
            })
            .then(res => res.json())
            .then(res => console.log(JSON.stringify(res)))
        }
    }
})
document.addEventListener('DOMContentLoaded', () => {
    document.getElementById('destination-cancel').addEventListener('click', () => {
        axios.post(`https://${GetParentResourceName()}/releaseFocus`, {})
    })
    
    document.getElementById('destination-submit').addEventListener('click', () => {
        axios.post(`https://${GetParentResourceName()}/teleport`, {
            x: document.getElementById('destination-x').value,
            y: document.getElementById('destination-y').value,
            z: document.getElementById('destination-z').value,
        })
    })
})