interface Env {
  AWSS3: Fetcher;
}

export default {
	async fetch(request: Request, env: Env): Promise<Response> {
		return env.AWSS3.fetch(
			`https://<bucket>.s3.<region>.amazonaws.com/example.pdf`,
		);
	},
} satisfies ExportedHandler<Env>;
