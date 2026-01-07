// export default (srv) => {
 
//   srv.before(['CREATE', 'UPDATE'], 'Submissions', (req) => {
 
//     if (!req.data.countryOrigin) {
//       req.data.stateFieldControl = 0; // 0 = Disabled
//     } else {
//       req.data.stateFieldControl = 1; // 1 = Enabled
//     }
 
//   });
 
// };