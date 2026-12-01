Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110355;
	b=mF290EhJ3m0PWla1rf0B0WvWvyhgtk44zaeUYilRCFN+NQm40PGmwM5ab2sFhrAoH6La
	 D0pWFl4NfCHseJmPZYyuApzdnupLPfD4Tl4pV4uPIJjFMwAZxHP6IIm8+FvpvUfH3KAXl
	 7tTHuPYcFyZqB8JqGbWuqXNJYQ5cL65k7+GEXXqOmki1Bl72ytDjBNXTnwJEP5WG6YW41
	 XHp9lxwvNaiwKN8mKkPtdP0SfxCDK1yQ84z5ARLs8MopYX5Ij157cjey4MM7zDAQh7URM
	 wBKeA3luZEN10y0E6l4xU1NcCaW1yAp/cp76h9wxuZlh5fvL9c0ZFvwaul2+VGJPC9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110355;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kGHTpr2D5Bmq6p2WhuNwwKttLtboT2A89zKddtXOAzU=;
	b=avtAiFGGA8jBt2/iD0Hz2pS0BTBJaMN6I+msqiIkEV8jLliZlHcqGp0sCNYZbV1eirUX
	 u93jiajrrUQCF+tRmAC/2mQIzbJiDRFOAdRuFbghrK6mgDbnlzLgYUrICFu9Tcueh+3Do
	 VvgfkBsOyu6k7Hwgk+O5EyMmLBZbtHPce8ghKb2DWaEc1GFG6qsCnrHyVFzHmU5ygWeZi
	 se7mbqBVC1WIWWGTIv5XR/1DMjA32Yb3x1N6te1K1ToyHqsbk/E0aV23wZz3d4d7gu62T
	 sGjACIP/IptWA/W9X5qX9h7JtJCaZjIexTrdDB00q+V4CO0F5vccwYeHKX6nYoPznuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=EcUkXAjD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.84
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazolkn19013084.outbound.protection.outlook.com [52.103.43.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E839A606A333;
	Tue,  1 Dec 2026 07:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E839A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=EcUkXAjD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NNcmZDvug1uyYh1q8N4kYS4Sgvf8Hxme/cbty2KarK+DHyVw0tKFDZnMWAXcAUhmu3uwnhnUV0CT8H47uOUO2yBSqOsUt6YoIcnokVze0lE/vLMABVZK6Tc4bVWY/o8C2NWq5IGLaAjDyO0GOAxYfSfcgmgVvM+Dq51/80JgU/frQVP9A9UDuZXOi6+sGdHUHb6onPqGWUBrv8jylOyGCsfTCTCxKD6oXctpS/l+vBGR4ECTJ7HeeI4NtD/Qm3d2KcGIUGSg1l5bsufuMrAg0S23qA99sSUXpPIFOZz3WIbKBCnA7l11hybnvNUfDVVRMTvv0oAzMZ1+KVJC8JQTkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kGHTpr2D5Bmq6p2WhuNwwKttLtboT2A89zKddtXOAzU=;
 b=lRisCgRFG59qPCaPE71ZsbZp7cCKCiLfMpVAgzhTGdrb/rzyqP8RYDXldhkCoTAEleqbcjSdhrOEsvb18ufv89raI2rU7pabhw/GjNcOnq2pu7mB5Mx5PNARu+KcM63meqjWNyq4dvONSbUmDFe6t9HHcpvIhZnxUmyNj6snbKTD/p4wOFrBEAzjGxSvu54cuVc+/TYKGN+VgnM5OZDtCE3RW7Wn7IN2xhf3lTw9kh7DHwLtdfoS5eJOPcrYBTDg9lOZsD4soovT3lvVMDo3jFeHmVZuP817SGiaM8TOvYnDC3fbdRvLVIsh55c0DkuDi9B0gedDuvHiW6znUh/MFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kGHTpr2D5Bmq6p2WhuNwwKttLtboT2A89zKddtXOAzU=;
 b=EcUkXAjD7E9KbK7EyaaZnF1Q/hCdS4F/6YhxLSeP4F01IpymvsPZgbxXlaJLPqBO/Z955GMqeDlzA2cqvRtXXhiTXFVMI0IpNrfiDigkSwYfJmkHO7pDIgl1/zz0QELn6upkGO2rqEbxfIqCUI+s/IgOd5BTepoWltgIba8Kp1AaMI1Jn6/usjH2QpebsShirQ/8n8IxC7zMmTjr8DE+3NbzC0XH+Bk0HL/ef3duRp1YuSzRJcRB7ladnsha+Y2wgTAHX4okkcmsAsl6RuUaXaBL+00dSA613EVjReHgnoxfQumUzyBLlaJKoDpFzxjyfUVzEvcSAJ6zqYJEey70bw==
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
 by TY0PR04MB6344.apcprd04.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 07:32:25 +0000
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230]) by TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:32:25 +0000
Message-ID:
 <TYZPR04MB74911CBD52D39E3958D88728F34D2@TYZPR04MB7491.apcprd04.prod.outlook.com>
Date: Tue, 1 Dec 2026 15:32:16 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] RISC-V: KVM: Account G-stage page table memory
To: Tan Chi <tanchi25@mails.ucas.ac.cn>, anup@brainfault.org
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, tj@kernel.org, hannes@cmpxchg.org,
 mkoutny@suse.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, yosry@kernel.org, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
 cgroups@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, lkp@intel.com
References: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
Content-Language: en-US
From: "Nutty.Liu" <nutty.liu@hotmail.com>
In-Reply-To: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0026.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:5::7)
 To TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
X-Microsoft-Original-Message-ID:
 <d17cbefb-f0af-4ab2-aa98-c40807425a95@hotmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYZPR04MB7491:EE_|TY0PR04MB6344:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4973209d-e42b-4aee-97a0-0a1259bda04d
request-id: 705bcf67-4cf1-4deb-6c5e-08df4f7d3df2
X-MS-Office365-Filtering-Correlation-Id: 705bcf67-4cf1-4deb-6c5e-08df4f7d3df2
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|22121099003|15080799012|4140399003|24121999003|25010399006|55001999006|39105399006|12121999013|19101099003|23021999003|5072599009|19110799012|22091999003|21061999006|6090799003|11091999009|41001999006|12091999003|1602099012|10035399007|41105399003|40105399003|3412199025|4302099013|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?TU1XVDNYRDM4ZkZOU2pMLzRhZHphaU56QVpwVElTK25kWTcvclRqVkgzbUY0?=
 =?utf-8?B?ZElJYURxZ2N0dnN1RExZWjJMSTBMRXYwTVdZUHU1RWdvVk4zV1FHeTBScGJl?=
 =?utf-8?B?UHZOQVBxSXd5MkdramJpWDNSdDF4S2hRbmoxd3VYWEFKcW55cmlYd2NLN0NU?=
 =?utf-8?B?cnhoVU04dnBrbW40aGxINmdkaUNjYjVNajJUTlcwTlhRTzRPV1c5TGJLc0RN?=
 =?utf-8?B?bktBYWN4YlVNeTFpNVNDY3cvc2V4N2RXRU45VVU4U1dWdEVkK1M3bis0YVJN?=
 =?utf-8?B?TE9DNURIenZEeFN4aEZEbUxwTGM3M1hNRWg3UW9ld2NybkZINTArcTlEVnhm?=
 =?utf-8?B?MXN3WktMdjZQWEl2VU1XZDRaMUtKeHljc29PcW9va0pQNE15M28vcEVIRzNs?=
 =?utf-8?B?WVZEM2UvWTFXUk1RYTVvNzJ0VktwVUhNSnJuM2tnY1FVSGE0aEdOV3Y1WTk4?=
 =?utf-8?B?bWxPRnJOWVhkdXZHa2IwVGdvcHJGNFRyQk1yNWVNU29ibzBLNjduYTdYbG9o?=
 =?utf-8?B?b0l6bm0vMzRLMWtQY1BTbzNoL0JMMUhueDZoaE9kRVo5aGxxcXR2dGNFT1c3?=
 =?utf-8?B?cURqbXZ3eUVsaE9JSnNhZHFodVR6VjY0TEJVYVNtdmhHR1JoSmY2MHV5RjVH?=
 =?utf-8?B?SituT21vejN3WFBSb2hpUWY1UXRPQ0taekpONjBwRXRZY1ZrT0paRlJuU3Ba?=
 =?utf-8?B?ZDFhUGdGamg2SGErK2lFTjNrMVVLcjR1N0tQWlpsTWxPSVZBSEQ0UzQyU3h0?=
 =?utf-8?B?dVdhenBIL282L05ka2lJTXp3UFljZG9VOGNwWi9nOVNlTjY3OHpBeGM5d0xh?=
 =?utf-8?B?RGMrWi9LM08wbVllL3hVd0xUWHJqeEhVanA0a2lrRkJjZG9qTzZZSnlsd2JU?=
 =?utf-8?B?WkFPWnVXZ3R6OTNRSHJEbzVCVUVSMENLK3lOK1RMTGg3RmZ5RVVncVdocTMx?=
 =?utf-8?B?RTdvR3VnYWRMQ1dmV0IzUERkVDBCVEIwcjU5OTNXYWc4dC9lZzFvV01HQUhU?=
 =?utf-8?B?VzVrcVg3VmlMeDAraG9MNUs4a3VlaGhBQ01QZEdTRFIvMEN2a1pSVGFZS2Vk?=
 =?utf-8?B?MVpjdFFncG1SMUlzaEFiRnhWQ2dXUXEvSHV5dXJXOXZYMDhOYmk3a3graDZU?=
 =?utf-8?B?ZUNUWHRqTy84U2dqejQ2YjB4a2ZVS1RTL3JBcnpOQzRwRm1IU3RNODNFWXBH?=
 =?utf-8?B?RVRheUF2WTdRWlNOY20wdTBud0x1YThBcm5nRElDR1k5TUJocVU3ZEx5L3lS?=
 =?utf-8?B?NzlydEdQalI2N2lEMFRTdWtyMEc1WHNHUHVVS1hlMFcwYkUyUjRPUWI5MEdX?=
 =?utf-8?B?VlBEOTBIWnM0bVQwMk1NM2FGWWR3djczNlVOV0cremVaWVdKOTdxSTE5Q2hJ?=
 =?utf-8?B?bktnUm5BSXVFbDRsM2dMajVYWkZiVGcyTUdpRitlV1BBQTFLZk95YTJxbll1?=
 =?utf-8?B?WXQ1ZEp3QVFBM3crMnZTUWt1WWhiZkRrWWltZndwbzB2MWYwUWlCWXNYRDF4?=
 =?utf-8?B?bUgvQW5MSUZyNmM5WWdJUm5mQ3JLdkozU3Myd3doOEQvb2xLQmEwNnc1aVB3?=
 =?utf-8?B?S3VsUURmOWdnQi9HeEo1cm9hNlpQZzNid0FxNmJjcS9xNWU2aGhuSUNIK2Zi?=
 =?utf-8?B?YnFkamNqV1FvKy9hQkRuSHd1Wmh0SGFQSDhxS0NhMUV6cWRjanlWdEhDU2dE?=
 =?utf-8?B?SFlubElPREFMV0tWZGpya2xRTERnUmgvd0NZcm1pM04rV2dsTFJVVGpkZEJq?=
 =?utf-8?Q?ioyiGZQVVOSPay8W/lmXAWuoKGRXh7Dzg7wtJZr?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aHYwYnhsM3ErVk93anhhSXZLUXZxbk0wdnRBZGtzRnNFN0oxbWhCVVF1VXJo?=
 =?utf-8?B?L3lIT2srK3dVUzdwZVhQbkYxSTlHOXo4YytZL1VEVHhlSUF6dVA1c01RajR3?=
 =?utf-8?B?c0l6VXV0cDUwc1crdEdwaE5pWUd0SmhXdnI3SG00dDBoRU9DeTZVL2ZST05u?=
 =?utf-8?B?M0IrVkdZaE5mdnBHWXZKcjhjV2NBdkRuemhBdk80TXgvVmUxYUhqcUhsb3pG?=
 =?utf-8?B?M0g5R1NEMGMvUTdkcVVWZUtBQlZPN2ZPWFZQNXdmSWdkWXdiVlU2SVBiWk5k?=
 =?utf-8?B?U3JITlNoZ1VxUjcvMFFCb3hZRnpjM2xaRjFUL3ZwQmI3TThHZmg2c3ZRYkNX?=
 =?utf-8?B?Y3lXdG91cU9kM09WeElhZmNVYW5LRnNXcGI0SlluVU1ycWtiYUtYUTRmdWZY?=
 =?utf-8?B?RFpVTGY5WlVRZ0xFS1FITjlSdkpDOGc4TDNneWVDV1l5WE5ZVVd4UUF4c1Fx?=
 =?utf-8?B?V203SktvWXk5Q0I2Wll5VU8wMUpiWHRoa3Y3SUN3Q1RrRVJwSU9semRSMGpF?=
 =?utf-8?B?RkZmZDE0V25Cc2M3WjdJVlNyWmpyUnJJYXhtRlJMVFNoeVhzU2w5T3R5cjZV?=
 =?utf-8?B?MHZSQUxFMkhJYmNjRlhRQTNCL3F4NUQvdkFKMmExRjkyZUhPN1JjanZJYmxu?=
 =?utf-8?B?TDdBYUtqUGViUFVJcmdaR1M4OG5kQWVRVVRHMFNadHBNTjMweUQ1RkdoRDB2?=
 =?utf-8?B?Q296R1B2cGNGM25TZktMZ0ZpcytVSFVoS3oydDlSQXlWM2RqUmhzdHBzY0I5?=
 =?utf-8?B?Q094R1NLZkNyM3BwNWlNTk1vYWUzNWtQV0FHZnBOd0JEUS8wOWp0aVV4ZjBJ?=
 =?utf-8?B?R21COEplSGtPcjVpMkdlQmFaeEpiaTczSHE4SWJPZTUySkZKK0ZrN2F6Tk5i?=
 =?utf-8?B?MW9KRFFqZ0RJdkpsS21nU3QyRFVyQUFJNFQ0Q2V6N0htY3ZSTUZKM3FKV1N2?=
 =?utf-8?B?b1UyU2dpUWp6Q081cWFsOWJWaElwaHhseWNRRUNRUEpvLzhPZWN6dW03SWEw?=
 =?utf-8?B?VE45RmpUcis3ZkdYRnlSNnh0TTdQejJWcTcwT0NXZktJOGRvV2Y5cmZPWGs5?=
 =?utf-8?B?WS9yb2gxOUVjaTIxa2l6Z2RrUmxYcGpmSElXU2wrVkhvUTBJUEhRMldDS3FE?=
 =?utf-8?B?bzUyTlBnNXlXNWdoTGRXTHVZUnpRc0hwekpyaFRPb2xkbFZKeldnQ05jc3px?=
 =?utf-8?B?aUhqcXJPN0tpMjBKNmtDc04vUlJnYXU5ZEJVcVdaa1hVRURuM2NISDFRcEZp?=
 =?utf-8?B?S3hUbVBHaEQ1ZWduSXRhc3I3Z3dwZmczUGx3V21WWlFsdFBLZTRlYWRHYVhS?=
 =?utf-8?B?V1VKZTAxaVNWc0UzczdlZ0RQVHdHQVJOejB5ZmtFeUdZRVp6YjlscGhselpX?=
 =?utf-8?B?K3YrUTYzRzkxcnIrRW91QWp0SUtSN255Qms2dWpSN2ZXZFZMOThTYlhnV25N?=
 =?utf-8?B?RG9aWGhWbVpnYmNUVUw5a0padzEwcGlWVmY5aW1YMnZCUm9mQWdCUEI4aEdh?=
 =?utf-8?B?VlVyU25sVXJkRDd5VnpZTmNjZWlQNHc0TnJkb01FSTl5dVBWayt1L2xGWEFs?=
 =?utf-8?B?c3UyYXlrSWpmaEpEVUpzZi9RNnJTN3J0L1FtamdDVWVEVjNhZlZORmhsNWNw?=
 =?utf-8?B?bjNrWnhwTjYrQ3oyV2VGN3piTGE4aitWZStnbXpWNjJsZ3FQU2kvbk1JaW5v?=
 =?utf-8?B?Uk54UnE0SGNGM2d1ejZkRHpVZ213ck92cmMwYjJwZWRtNFhmUkQwVTN1VU84?=
 =?utf-8?B?UWxoRTJkYTFpUUp0TXhSTENFOG5ybFI2R1BWcXhEMWZXdURwbmd4Q1hLM1o4?=
 =?utf-8?B?ZjhjKzBCL3VjY08zVmgwbjVJaW0vOVFESThzNkdrbisyM0dBQ1ErOTcyZ0Vt?=
 =?utf-8?Q?PC9K3yDcACurM?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-c3e7a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 705bcf67-4cf1-4deb-6c5e-08df4f7d3df2
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB7491.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:32:25.2106
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR04MB6344


On 11/30/2026 10:36 PM, Tan Chi wrote:
> RISC-V KVM currently does not account G-stage page table memory
> in NR_SECONDARY_PAGETABLE.
>
> Use kvm_account_pgtable_pages() to account for the allocation and
> freeing of the root and lower-level page tables, including those
> allocated when splitting huge page mappings.
>
> This makes G-stage page table memory usage visible through
> SecPageTables in /proc/meminfo and sec_pagetables in the cgroup
> memory.stat interface.
>
> Update the documentation accordingly.
>
> Tested on a RISC-V KVM host running under QEMU TCG with Sv57x4.
> The observed G-stage page table memory usage was:
>
>    100 empty VMs:                         1600 KiB
>    8 GiB sparsely mapped with 4 KiB pages: 16448 KiB
>    256 MiB mapped with 2 MiB pages:          36 KiB
>    After enabling dirty logging:           548 KiB
>
> The accounting in /proc/meminfo, /proc/vmstat and cgroup
> memory.stat matched the expected values and returned to zero
> after destroying the VMs.
>
> This reimplements the work originally proposed by Yosry Ahmed
> in 2022, adapted to the current G-stage MMU code.
>
> Link: https://lore.kernel.org/r/20220426053904.3684293-6-yosryahmed@google.com
>
> Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>

Thanks,
Nutty
> ---
> Changes in v3:
> - Rebase on riscv_kvm_queue.
> - Move page table unaccounting to the RCU callbacks to match
>    the deferred freeing of G-stage page tables.
>
> Changes in v2:
> - Use the allocation order to calculate the number of root page
>    table pages, fixing a Clang warning reported by the kernel test
>    robot.
>    https://lore.kernel.org/oe-kbuild-all/20261126015340.s7bzBtEB-lkp@intel.com/
>
>   Documentation/admin-guide/cgroup-v2.rst | 4 ++--
>   Documentation/filesystems/proc.rst      | 2 +-
>   arch/riscv/kvm/gstage.c                 | 7 ++++++-
>   arch/riscv/kvm/mmu.c                    | 9 ++++++---
>   4 files changed, 15 insertions(+), 7 deletions(-)
>
> diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
> index 9e3c67b02ae2..c79d6432ecc3 100644
> --- a/Documentation/admin-guide/cgroup-v2.rst
> +++ b/Documentation/admin-guide/cgroup-v2.rst
> @@ -1591,8 +1591,8 @@ The following nested keys are defined.
>   
>   	  sec_pagetables
>   		Amount of memory allocated for secondary page tables,
> -		this currently includes KVM mmu allocations on x86
> -		and arm64 and IOMMU page tables.
> +		this currently includes KVM mmu allocations on x86,
> +		arm64 and riscv and IOMMU page tables.
>   
>   	  percpu (npn)
>   		Amount of memory used for storing per-cpu kernel
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
> index fa7a468e8edf..cd1a74da287c 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1208,7 +1208,7 @@ PageTables
>                 Memory consumed by userspace page tables
>   SecPageTables
>                 Memory consumed by secondary page tables, this currently includes
> -              KVM mmu and IOMMU allocations on x86 and arm64.
> +              KVM mmu and IOMMU allocations on x86, arm64 and riscv.
>   NFS_Unstable
>                 Always zero. Previously counted pages which had been written to
>                 the server, but has not been committed to stable storage.
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 66e25b6b4743..241f4c19ca18 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -24,7 +24,10 @@ unsigned long kvm_riscv_gstage_max_pgd_levels __ro_after_init = 2;
>   
>   static void gstage_free_page_table_rcu(struct rcu_head *head)
>   {
> -	put_page(container_of(head, struct page, rcu_head));
> +	struct page *page = container_of(head, struct page, rcu_head);
> +
> +	kvm_account_pgtable_pages(page_to_virt(page), -1);
> +	put_page(page);
>   }
>   
>   /*
> @@ -182,6 +185,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstage,
>   				return -ENOMEM;
>   			set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>   					      __pgprot(_PAGE_TABLE)));
> +			kvm_account_pgtable_pages(next_ptep, 1);
>   		} else {
>   			next_ptep = (pte_t *)gstage_pte_page_vaddr(pte);
>   		}
> @@ -379,6 +383,7 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *gstage,
>   
>   		set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>   				__pgprot(_PAGE_TABLE)));
> +		kvm_account_pgtable_pages(next_ptep, 1);
>   
>   		if (flush)
>   			gstage_tlb_flush(gstage, current_level, addr);
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index dee36dc77c8b..e92d564f9c77 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -802,17 +802,18 @@ long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu *vcpu,
>   int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
>   {
>   	struct page *pgd_page;
> +	int order = get_order(kvm_riscv_gstage_pgd_size);
>   
>   	if (kvm->arch.pgd != NULL) {
>   		kvm_err("kvm_arch already initialized?\n");
>   		return -EINVAL;
>   	}
>   
> -	pgd_page = alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
> -			       get_order(kvm_riscv_gstage_pgd_size));
> +	pgd_page = alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO, order);
>   	if (!pgd_page)
>   		return -ENOMEM;
>   	kvm->arch.pgd = page_to_virt(pgd_page);
> +	kvm_account_pgtable_pages(kvm->arch.pgd, 1 << order);
>   	kvm->arch.pgd_phys = page_to_phys(pgd_page);
>   	kvm->arch.pgd_levels = kvm_riscv_gstage_max_pgd_levels;
>   	kvm->arch.pgd_split_page_cache.gfp_zero = __GFP_ZERO;
> @@ -823,8 +824,10 @@ int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
>   static void kvm_riscv_mmu_free_pgd_rcu(struct rcu_head *head)
>   {
>   	struct page *page = container_of(head, struct page, rcu_head);
> +	int order = get_order(kvm_riscv_gstage_pgd_size);
>   
> -	__free_pages(page, get_order(kvm_riscv_gstage_pgd_size));
> +	kvm_account_pgtable_pages(page_to_virt(page), -(1 << order));
> +	__free_pages(page, order);
>   }
>   
>   void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>
> base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
