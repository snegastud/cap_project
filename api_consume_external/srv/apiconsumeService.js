const cds = require('@sap/cds');

module.exports = cds.service.impl(function () {

    this.on('getstate', async (req) => {

        const { stateCode } = req.data;
         console.log(req.data);
        if (!stateCode) {
            return req.error("stateCode is required");
        }

        try {

            console.log('Calling external API...');

            const countrySrv = await cds.connect.to('country');

            const response = await countrySrv.send({
                method: 'GET',
                path: `/countries/${stateCode}/states`
            });

            const data = response;

            if (!data || data.length === 0) {
                return req.error(404, 'state not found');
            }

            const result = data.map(x => ({
                name: x.name,
                latitude: x.latitude,
                longitude: x.longitude
            }));
        await cds.run(INSERT.into('api.db.State').entries(result));

            return result;
            

        } catch (error) {
            console.log(error.message);
            return req.error(500, "internal server error");
        }
    });

});