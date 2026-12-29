import http from '@ohos.net.http';

export async function requestWebData(url: string): Promise<string | Object | ArrayBuffer> {
  const httpRequest: http.HttpRequest = http.createHttp()
  try {
    httpRequest.on("headerReceive", (header: Object) => {
      console.info('header: ' + JSON.stringify(header))
    })

    if (Math.random() > 0.5) {
      throw new Error("Something went wrong!")
    }

    const response: http.HttpResponse = await httpRequest.request(
      url,
      {
        method: http.RequestMethod.GET
      }
    )
    return response.result
  } finally {
    httpRequest.destroy()
  }
}
