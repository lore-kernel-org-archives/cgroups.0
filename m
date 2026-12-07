Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628838;
	b=YwaCtZfdgwJAuDrx+Tm6hUw8ZgnGsRF70wd84+wusMGIf/NOWQpMIYpHDcuOBK+MQ3BN
	 ttG1IOkl/6j69Q9+E911txGDEctZ0k4kDgCa4LJbZLRkmv0OJ4L9f5IFdqPR9+KYJwFWA
	 5G6HUWdba5NjdKyj2KAjJrp25Q8T40HQZ3UYB4KTAO+oFcNybR2l0NQ+0UTr3/UgsydWI
	 VBGLEXVXnFII3jBCcogx4fQo2g7n0Dv50FsGZAdqy48gckyvK3oCsukgVAmcGgjKDXvxh
	 sPEmrdgdbREB9Jrrnhu/GCsXFtFTAAWuB7h+TSY8t1yMu07QqSkjJeJTmzTVCm0kK5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628838;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Ip8H8h0XycBImsUyzWiWhgT5mN+0w4MeGTMwbovCNdY=;
	b=3zC/ukR88xU+LYHfTWnd9e0dRoctS/xv4EKYHuGt+QhrM+0WGtgAHcVpsIB8mrTT5Vyx
	 k8KzMfUOg/D/9rvrz5lfLu8O6lyIuacQVyEWj2tV1dsAWCxr459vThFXIZMEzVy2EEW+0
	 num6klIbkIh/g+VARXr5mK8rc8UeB8fmZbGjnfAcPwcbysVLsCxWsaIZRmd9Tt89D3SHC
	 P82eG/ZR9V9Cqg8sYpDYulpG/FJItQmGLbNUB92Xw4n4atsoNyGNIaFtomkH8KqlYs3GH
	 tesgc16FoY91FrAAQYOJO3J/wGfEWt9thjA6FXCPkAh6WIkhZMp07fyWTj7U7hupoig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GGtXFv6V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.57
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012057.outbound.protection.outlook.com [52.103.2.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC80606A31D;
	Mon,  7 Dec 2026 07:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GGtXFv6V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=igD3JfB+XEOx4UtGjqPy932mu8hXzhfe0x5Ctun3lD1jxW8P48mD+59TqGsZaI9F4YEOZbu0LCSZ25B4F1xZjevWP0s1InkBO2BRu+BQ8iLfFN7k14zZDDfPu9u6BU8g9mRi9mk1U6xqjJIKsQ8YdAZ77Q+dj23min+0jTHtZqjkUTpF4Osr1W1tdk6gUzn+ISk499pDI8Fzwnjr2AHrt14sVjubC7++nM5bHUa7kvRjW5EpWyyO4VLJbSWOcZWcXqW7iSSRmTvGCvxd2WEw10Uh2ZQdZ5OIu0QMVMKePRRKQE9ViBfDPiB86C+nGv2E2UXwSgnHbmszajGPidmy/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=Ip8H8h0XycBImsUyzWiWhgT5mN+0w4MeGTMwbovCNdY=;
 b=eDOBr6YITnnGST9igc8G6M9kL5pY+HqIWf5Q3fme9IJn29QgX+++ItBtgyuV/efp3Kq3CZQ7CTzeHukjvBGXuHRkyNXvntHknTwePwACUpDSB1qKB3NvKrBMMB2gJCjmABpC4CBvVwPFSBQa4eI09ODFF0U78zuyjamGtaXh4eePzpMRfmnpIb2e/VY6+oNDe4VjWGIOsRO9OJxOeAt2RqHT4nPqswFHnfhRPO3KH35MJ1fXXgQvpgMhE6gBI30GKFBP7A82qkLvDP9s/9iiWdRvJYup0iRygIeiDEUZ34fMDKsv7tvuKaGilIf97JVXaJFAtFpOsf0BppeHYSiC3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ip8H8h0XycBImsUyzWiWhgT5mN+0w4MeGTMwbovCNdY=;
 b=GGtXFv6V+GWdMgMNTcPZhFuPph2tWduCwCmCr1M9MM2QGyWzgtG/2i/1Blpvlj3IEVOyolhN4wk1pSsOu+8Pp8JXqKsVHYKr+N5MxUTqKZ48CXomYi9G2dnQncZNFqbR3Omi5UEzgnBnTwuK1ZnIyTjQ78whZ1YlO4YzdtSZxfpbimtH1hTERFFsvfVYtCpmejmFQ31HCNF3ZfdK23o1aDcl9ALCyfmFYpwh8i01WtpIQrBsWwk3og1NPEuCwvQqChIZOtZy80mBdCvBFlBjp67J9bxhFYoAeChd4Huhg1MPnd9geO2F3pUVE54nCVsZX4pfFv94WgKF78rnpkIjSg==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by DM4PR05MB10196.namprd05.prod.outlook.com (2603:10b6:8:180::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 07:33:55 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 07:33:55 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Binbin Deng
	<18983559317@163.com>, Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko
	<mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt
	<shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, Tejun Heo
	<tj@kernel.org>, =?utf-8?B?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>,
	"cgroups@vger.kernel.org" <cgroups@vger.kernel.org>, "linux-mm@kvack.org"
	<linux-mm@kvack.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sashiko-reviews@lists.linux.dev"
	<sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH net-next v2 3/3] net: multicast: account device records
 created by sockets to memcg
Thread-Topic: [PATCH net-next v2 3/3] net: multicast: account device records
 created by sockets to memcg
Thread-Index: AQHdhJFYFw2pwKHnR0qT5f7iI6n/5g==
Date: Mon, 7 Dec 2026 07:33:54 +0000
Message-ID: <20261207073347.3260473-1-x-professor@outlook.com>
References: <20261205081856.2229881-1-x-professor@outlook.com>
 <20261205081925.2230129-1-x-professor@outlook.com>
 <sashiko-outbox-252269@kernel.org>
In-Reply-To: <sashiko-outbox-252269@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|DM4PR05MB10196:EE_
x-ms-office365-filtering-correlation-id: 2c04e2a2-3b39-454c-7665-08df543472af
x-ms-exchange-slblob-mailprops:
 a+H6FLLcF3oArmUeIqZHaFYD1WEyA+laSNSH64zWsMBuNZNI/fQQm5prVG348LqBXx8WGkgp75fSVgyEBEwWgyKokvtCo7h9Us0KNdzZDSEYgGy2IVGgQuLhe4N+8JfcdZwM7l63TjdIdKEatjbOpCTV9fIVTsUQxlQqnYvK6Ph6PY0mrEEt2fDhNBfaN2/ezntk7rnwgijtm5OZ7vrcqvRtTlI5scGrFDM9wbWb7M4IwUjKKIdzT4ySNrFIHbE3NRFxjmxxE4HXdRx6EQlaxbQfLMXZESRsvajuptOrdetdbCwmc1baHZLuHuS4Akz0zsEJQHR3hVGI9sLh10TjCF0uAwrxXuoBrlRdTS0ioYDd/gNjFmDKmmosyFG1Z7RBq/eCr/aMYps6zyOdavkOEAosQFuFLCEQsQbGKHbHyjjuzqCn2j9jAVv6z7rQvJBiw0wCL3witfcNkx0D3vni28R75z1B1KLHsadxgsEGoLPGn9PWsqujICiZRJ8rxwhUtoOISzF0aW5/giNBc+RH557J7d0vOg9hkJsZwlYIBxRlaToYvkdWiXZ3rHcK7bEwQiEE8f7Qwri3CXgkt/rdyall3eaPuLcMUZcdlWcFPsTgV6mKkoJy2TCm7g/kJoBAzTTcnu9Vjk49JmXopCKpoFWIFN8BrLgHGvkCRwnPCES0XnpRNuoCmBPqblLL/ZCZc9MgXoNo0GCJcTf2S35uNTdwCevypAbnikSOiBC9uT23vlrO7u48EznS9pLnDEYxWOAk2aMl6UZiKI9LT0CVEuclni7f22d5ZBNjSyPeW/XVQxA6pEbeQlwjegV+KMEJ
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|31061999003|10092599007|25010399006|51005399006|4140399003|12121999013|24121999003|11091999009|21061999006|22091999003|38102599003|8062599012|15080799012|8060799015|19110799012|10035399007|1602099012|40105399003|26121999007|102099032|3412199025|440099028|4302099013;
x-microsoft-antispam-message-info:
 =?utf-8?B?d2J5VFM5cGlaWHNpanVMZnZWb1ZoR3lqNFQ2eWhRZThwaU56eHpHQk5KS2k0?=
 =?utf-8?B?RTQyNUVneWVxTTF4cWtvMjJobjdUV09mamgxaVBBNzRmRUZ1Z0pZcmlsR2RW?=
 =?utf-8?B?djQrSG5hN1VIUG45N1NXTjNaUDNTb003dzBEZ1ZiMzI1c1E4ZEd0dWJueFhT?=
 =?utf-8?B?VG5iYkU1UlZNaE8rVU9MK3EyWktub3NOamVxSElxMnEzTGozQm5rbGdBNVNG?=
 =?utf-8?B?NEdjeHFMUzRCeFNaSkxZbllNZmQ0cXppTzdISWVLV3pyVERRRTRpS3JBRVhD?=
 =?utf-8?B?RkYxSEt1UjdkbVU4M01ZcHZ1T0tBRTNHaDNiU1Z0SVYra1djY2dMQXJBbXYz?=
 =?utf-8?B?ZE1YNG5yRFZMRFR0ZjBEb1V4Z3NxRTQ1SkNyakhjbnBhNEZBMTZuNEpaUlJF?=
 =?utf-8?B?WXF4cWJJL09MMzdXZ2kzUWdVaHhzaXJHM3dSeTIrTTFUZ29RbFhUNDZqdmth?=
 =?utf-8?B?R2ViMmtBUno2cmZONVhTWmxqU2FLQ24zTER6MUEyN1h2LzdoeDJ0RkY5Z1FU?=
 =?utf-8?B?WVhZdzhETkh6Q3lOWmdqTDZTODBKb3p3TTkzejBuTFJHNXJhZzNGbENONDVa?=
 =?utf-8?B?dVNMeDhZWS94YmV6TmtJTjZpUGp0WllML0RmeU1hTlVaZWYvdDUycGlMSmNH?=
 =?utf-8?B?M3R4SGZsM2pia3YxV1lLd3hZbkJKU3doYTdWbHpEZ1RTWXk1RVYvSy9NOVUw?=
 =?utf-8?B?byt0TkZnVktYeUx1SGxHQUp1STJPYWZ0b2g5b3hTWWt2SFl6dE52MEFQaWg0?=
 =?utf-8?B?ZXZON0tJWGxwUktrcVhBQ3o1UGZkM0lSYVJ5dW8yZXRxbktwOGhyV0pPVFpt?=
 =?utf-8?B?dHlDVG5mVXdnOC93UWRVVzNQZFdlT3JidEJHN1pPMjhUaFFBZWNyeFJLb0E4?=
 =?utf-8?B?Z081U0MrOWxWM0tHY2xnRWlPTnYxUUNKY213ODRnK1B1eGwvdFV3R3dpTlQv?=
 =?utf-8?B?TDJXNWVXMytxMVlrYzhHbXhnL05YaUVnQXcxN1c1S2ZsV01peEVQc2o5TTBL?=
 =?utf-8?B?MzdKRGNzMEpHWU5pUjhSbzU3VENjaERvRlFHK2UwaHRubFZHK1NrUEhWWFFj?=
 =?utf-8?B?ZmVnWE9nbEliVGhXQ29FdmhrTXlkREszS3hNTnJtNjZZYmpDZ0RmZUoxMm9G?=
 =?utf-8?B?aE9VSVRyenFLVTJGaFFGWTUwNytmK2p4NDV3d3BzaVZaUTRWa1dLUlpDL0tz?=
 =?utf-8?B?QW5VWndBYndxSGhFNDRqN3RtU0JNUHMxWVFYUC90ekJza3o1VEZLemE4YnAr?=
 =?utf-8?B?UHJ1d0NZdGJKU2VKbnJVWFd0TGtGZWFoU2ZhMUNQWFJ1TnBvVzFkY1RFbGRJ?=
 =?utf-8?B?RlBZR0pCMVMwR0RDM0tVS2JGNmhOa3F1eE9jR3o0aWJUMG5tY05BMlg4a3JV?=
 =?utf-8?B?c2xYRnF3QUJQTVFydFdrSFNJV3FlNTVWeUh4anZzcnRqdzlRUFB5T2dGNlo0?=
 =?utf-8?B?bFlDUm9KdHN0NnRUQWJPMWs0TFNqeDdyVkd5SUpIaTZQUXNFRisxV1Q3ei9v?=
 =?utf-8?B?WTVNUjdXcndLbFZITDlic0g4c3h2aHJzdFZ6QnFGYlhzWEdReUpFNnprZm4w?=
 =?utf-8?B?RUVVK0JXcXhoTWxyOC80QnExaVVsTTBIV3E0MThSNWl6eFUvMlZVSkR2OU1S?=
 =?utf-8?Q?lioMyweMRN0odpDfXjz90qD7sg5Vmw52qO7GCLPvZDfQ=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bHZZdVZCeTRIdFRRZXdGTzlzcGM1R1o1OWl6T3dYekRLb0JuSDNFaHVXQjBj?=
 =?utf-8?B?VjMrNHkrbzl3czA3MW1pczZManFpNmUvUGxxdktQaldjUXFHY2RLdWdReTNJ?=
 =?utf-8?B?bTVTZThBdDk2ODhjNXBPMmtPQTQ5TmMraCtnS1hTNTZrb0lvbjY0cU5KRTRO?=
 =?utf-8?B?aFpDcWRlK0dDR05KZkNUdDhUUmJra2dZcjFFVitTQURrT3l5TG9tSXg0WUE4?=
 =?utf-8?B?QWFSZjR3M3dKc2doays1RHQyeWRLMCs2QzdjaHc3cVkrRTVaVTVIYWdwSEVC?=
 =?utf-8?B?S08ra083c3pSOUh3U0VvYjdtem9CNmdyVm4vbVE0ZGswemg0TWh4T2RmOVhG?=
 =?utf-8?B?TXRWVWZ4OG85Y254R1AvTzI3THlZNHdvTlJTTWdVMU9UVERvbDdyZi84RWFB?=
 =?utf-8?B?bHQ2YmMwUm8vVFVndGJGZG5OWFo1NVdmSDZFd3Z1Q25VdGRoK3YrZlNWU2x1?=
 =?utf-8?B?M0MxNUhJVHBKRndoODlQdFlKOE5wQUgxc0p3aWZWdGk4VHB6djkySVBkQWZn?=
 =?utf-8?B?VWZDOXNkcVdhTjRhQWJPSlcyS1ZZNEp0QThHR1lBanY4eHdlRm5pR3RiTGUx?=
 =?utf-8?B?Zk1BdDlhSWdtQmMzdThEemM0Q3hGK2czcFNTYmg3b09xdHByVnpBczkrRkpx?=
 =?utf-8?B?a2FlWEowREZkYUx3WTEwM1VFeDFtYUpjTG9iM3d6SVluNVl2TmdhZDBnOWJ4?=
 =?utf-8?B?RERrU2NlcTZrQ1V2ZTdzeXhpSmV1Y1FSYU91dlYvcUxGVlJQSkJLWk8wczFx?=
 =?utf-8?B?MUx5d1dabUM1djJzNFJJME82RTNSUndVL2xZeHJqVHp1WUpGSGVtN2hUM2FU?=
 =?utf-8?B?TDVpVVgwRzB6ZVlIT2pMamhKcDFZUGxJeE5lenZEUVlQWXU3SGRVVVJSdVpl?=
 =?utf-8?B?U21jQTlXM0ZkOVZIRGIwcWVWNmQ5MUFFRCtPSGF6SmE3K2VERmp3dGtqRHpO?=
 =?utf-8?B?a2IrMU9VVmlMR013a241QjVUUm5wUjh6YytUdktaM2lxakZUREtuM0NLTjNs?=
 =?utf-8?B?UlBGMEc2c0RpZDJxTU5UOG1LWUYyTXlLRFlsZTRhRVp6OXVzQVdtbS9MTGNP?=
 =?utf-8?B?cGZVT1F5endPUmM0Q1FJRzBCbEhvN0E2QTRoYmUyVjR6bWl1TmR5ZStQL1ZJ?=
 =?utf-8?B?YXBqSXErR2lLeURCZG92ZkxtcncyaVpIVGhDZ1R5Z2lSdmFpU1pmd2pYU3lM?=
 =?utf-8?B?Rk9ETEozQ2pxelJ5QTVUQ1RNdWptMkRMZFQ0UTljSW8rVWtvd0NPRU1jb0xI?=
 =?utf-8?B?V2QxK0tVVURCanFPYVNBdVArVTkvaDgyZ2QzQ3RVQy95N3R2NU5DMzZhNDVB?=
 =?utf-8?B?dVRoS2xjeSt6YXpwQXo3QVduWUlOdlk5dXBxWDh4WktzZm55ZkFkV1dZSDcw?=
 =?utf-8?B?eE1HRXRJYkd5SFhNNWNXekxYTGlwVWsvOVZMS2o5VE5XRVRKRG5ycnZYdjBL?=
 =?utf-8?B?K3lZMk1yTk5TVXBNUy8vRG1velZZMXRCM3BXbXdkRGhKUTlqWmZneWlUVlBq?=
 =?utf-8?B?WmEwNHk4Z1JOR051VGNFc1VPYm5OTjJGUEVhbjlKY0lmVW5QWElqd0R0dm4z?=
 =?utf-8?B?Y0E5TWdlekpwVW4wbFFVYURZWW5sSWEyWHlTM2ovNE1sOFRJR0lQMWRnV3JT?=
 =?utf-8?B?QjQybi9KdjArS2liVzF1OCs1N2VpY1BPVHJUUUk2QnVBTFBDRWpmdVRkaGRC?=
 =?utf-8?B?K0o4YjJZMHAxQ1JaZGlNbXBFMVJMTzlzMlZzcEVPclJZYXFUcklmdWx0T2hU?=
 =?utf-8?B?U1JicmRkTU8rMmpxQlFtdFZyb0lENVVVNG43ZkJRMzdGSHdCakxpZFM1cHdT?=
 =?utf-8?B?ckVGbFh5RzJaMExpb1lvSmJwWnFQeUFySHdnUlE2cUlxakpPM01BOHloOTYz?=
 =?utf-8?Q?quFIeXDbtc4Yc?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c04e2a2-3b39-454c-7665-08df543472af
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 07:33:54.8652
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR05MB10196

VGhpcyByZXZpZXcgd2VudCB0byBsaW51eC1tbSBidXQgbm90IHRvIG5ldGRldjsgaXQgaXMgYXQK
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsL3Nhc2hpa28tb3V0Ym94LTI1MjI2OUBrZXJuZWwu
b3JnLwoKT24gU3VuLCBEZWMgMDYsIDIwMjYgYXQgMDg6MTk6MzVBTSArMDAwMCwgc2FzaGlrby1i
b3RAa2VybmVsLm9yZyB3cm90ZToKPiAtIFtIaWdoXSBuZXQ6IGlnbXA6IEdGUF9BVE9NSUMgfCBf
X0dGUF9BQ0NPVU5UIGZvcmNlLWNoYXJnZXMgcGFzdAo+ICAgbWVtb3J5Lm1heAoKQWdyZWVkLiAg
QSBsb29wIG9mIElQX0JMT0NLX1NPVVJDRSBhbmQgSVBfVU5CTE9DS19TT1VSQ0Ugd2l0aCBhIG5l
dwpzb3VyY2UgZWFjaCB0aW1lIG9ubHkgYWxsb2NhdGVzIHVuZGVyIHBtYy0+bG9jaywgYW5kIGV2
ZXJ5IGNoYW5nZSBwdXNoZXMKdGhlIHJlcG9ydCB0aW1lciBiYWNrLCBzbyB0aGUgZGVsZXRlZCBz
b3VyY2UgcmVjb3JkcyBwaWxlIHVwIHdpdGggZm9yY2VkCmNoYXJnZXMuICBJbiBhIFFFTVUgZ3Vl
c3QsIHdpdGggbWVtb3J5Lm1heCBhdCA0IE1pQiwgYW4gdW5wcml2aWxlZ2VkCnVzZXIncyBsb29w
IHRvb2sgbWVtb3J5LmN1cnJlbnQgdG8gOSBNaUIgaW4gMzAgc2Vjb25kcyB3aXRob3V0IGEgc2lu
Z2xlCmZhaWxlZCBjYWxsLiAgVGhlIGNvbW1pdCBtZXNzYWdlIGlzIHdyb25nIHRvIHNheSB0aGF0
IHRoaXMgb25seSBsYXN0cwoiZm9yIGEgd2hpbGUiLgoKPiAtIFtIaWdoXSBuZXQ6IG11bHRpY2Fz
dDogR0ZQX0tFUk5FTF9BQ0NPVU5UIHRvbWJzdG9uZXMgdHJpZ2dlciBtZW1jZyBPT00KPiAgIG9u
IGNsb3NlL2V4aXQKCkFncmVlZC4gIEEgdGFzayB0aGF0IGV4aXRlZCB3aXRoIDEwLDAwMCBJUHY2
IG1lbWJlcnNoaXBzIHdoaWxlIGl0cwpjZ3JvdXAgd2FzIGF0IG1lbW9yeS5tYXggaW52b2tlZCB0
aGUgT09NIGtpbGxlciBmcm9tCmlnbXA2X2dyb3VwX2Ryb3BwZWQoKSBpbiBkb19leGl0KCksIGFm
dGVyIGV4aXRfbW0oKSwgYW5kIHRoZSBraWxsZXIKcGlja2VkIGEgc2libGluZyBob2xkaW5nIDY0
IE1pQi4KCj4gLSBbTWVkaXVtXSBuZXQ6IG11bHRpY2FzdDogc2Zfc2V0c3RhdGUoKSBjaGFyZ2Vz
IG1lbWNnIG9uIG5vbi1zb2NrZXQKPiAgIGdyb3VwIGpvaW5zCgpBZ3JlZWQuICBpcF9tY191cCgp
IGFuZCB0aGUgSVB2NiBmb3J3YXJkaW5nIHN5c2N0bCBqb2luIGdyb3VwcyBpbgpwcm9jZXNzIGNv
bnRleHQsIGFuZCBpZiBzb2NrZXRzIGhhdmUgZXhjbHVkZSBmaWx0ZXJzIG9uIHN1Y2ggYSBncm91
cCwKc2Zfc2V0c3RhdGUoKSBjaGFyZ2VzIHRoZSBkZWxldGVkIHNvdXJjZSByZWNvcmRzIHRvIHRo
YXQgdGFzay4KCj4gLSBbTWVkaXVtXSBuZXQ6IG11bHRpY2FzdDogYmxvY2tpbmcgbWVtY2cgY2hh
cmdlIGxvb3BzIHN0YWxsIHJ0bmxfbG9jawo+ICAgYW5kIG1jX2xvY2sKCkFncmVlZC4gIFdpdGgg
bWVtb3J5LmhpZ2ggMjAlIGJlbG93IHVzYWdlLCBjbG9zaW5nIGEgc29ja2V0IHdpdGggOCwwMDAK
SVB2NCBtZW1iZXJzaGlwcyAoaW4gYSB1c2VyIGFuZCBuZXR3b3JrIG5hbWVzcGFjZSkgdG9vayA0
IHNlY29uZHMsIGFuZAoiaXAgbGluayBzZXQgbG8gdXAiIGluIHRoZSBpbml0aWFsIG5hbWVzcGFj
ZSB3YWl0ZWQgYXMgbG9uZyBmb3IgUlROTC4KCkRlbGV0ZWQgcmVjb3JkcyBhcmUgb3B0aW9uYWws
IHNvIGluIHYzIHNvY2tldCBvcGVyYXRpb25zIHdpbGwgYWxsb2NhdGUKdGhlbSB3aXRoIEdGUF9O
T1dBSVQgfCBfX0dGUF9BQ0NPVU5UOiBubyBmb3JjZWQgY2hhcmdlLCBhbmQgbm8gcmVjbGFpbSwK
T09NIGtpbGwgb3IgbWVtb3J5LmhpZ2ggdGhyb3R0bGluZyB1bmRlciB0aGVzZSBsb2Nrcy4gIFRo
ZSBjb3N0IGlzIHRoYXQKYSBjZ3JvdXAgYXQgbWVtb3J5Lm1heCBtYXkgbm90IGdldCBzdWNoIGEg
cmVjb3JkIGV2ZW4gd2hlbiBpdCBoYXMKcmVjbGFpbWFibGUgcGFnZSBjYWNoZSwgYW5kIHRoZSBz
dGF0ZSBjaGFuZ2UgcmVwb3J0IGZvciBpdCBpcyB0aGVuIG5vdApzZW50LiAgSVB2NCBzb3VyY2Ug
ZW50cmllcyBhcmUgYWxsb2NhdGVkIHVuZGVyIHBtYy0+bG9jayBhbmQgd2lsbCB1c2UKdGhlIHNh
bWUgZmxhZ3MsIHNvIGluIHRoYXQgc2l0dWF0aW9uIGFkZGluZyBhIHNvdXJjZSBmYWlscyB3aXRo
IEVOT0JVRlMKaW5zdGVhZCBvZiBiZWluZyBmb3JjZS1jaGFyZ2VkLiAgc2Zfc2V0c3RhdGUoKSB3
aWxsIHRha2UgaXRzIGdmcCBmbGFncwpmcm9tIGl0cyBjYWxsZXJzOiBHRlBfTk9XQUlUIHwgX19H
RlBfQUNDT1VOVCBmb3Igc29ja2V0IG9wZXJhdGlvbnMsIGFuZAp0aGUgY3VycmVudCB1bmNoYXJn
ZWQgZmxhZ3MgZm9yIGpvaW5zIG1hZGUgYnkgdGhlIGtlcm5lbC4KCnB3LWJvdDogY2hhbmdlcy1y
ZXF1ZXN0ZWQK
