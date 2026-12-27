/** @type {import('next').NextConfig} */
const config = {
  async redirects() {
    return [
      {
        source: '/articles/focus',
        destination: '/articles/stop-getting-distracted',
        permanent: false,
      },
      // Posts and older shared links still point here.
      { source: '/plans/advent', destination: '/', permanent: false },
    ];
  },
};

export default config;
