Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.106
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609364;
	b=HjbuMOcE6kr2rAwy2F8vKgDM7z2aCAmhcT2pv5n6aAlxtegHb9Iz9QPjy2d8cO50hRxm
	 /OhMyOwQ9KXEis2xWW3YpoTKLzeLNbKsqg/79fVQJ9FwaolDaCAz4IsDCMeSEeAKSuaeL
	 fiapbJqD8p2gMMyVF3uqQNwX82Boh1qFd6VzarC7gubby5iWkeshovcLLDEUqXUJUU67J
	 DBF+KD4A8e2oAhKxf30NXbKSt2p3BF4rKWYOMUSTwQbpZcf9ctHhJCtaANgcFP622nAhu
	 VjPZViFqp2kSOuhCZ0zxqxlPIzvYl43/EDQodTcUWkozfDLLMB3EyEPj3JArNiamG7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609364;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jxEzTt6OO/o5O01L0AL/tag6Xt0/W1c3pBv5DJW5uYc=;
	b=JJUY6JacEDvzgAZoY4BpBHXFo/Nb5aucm2U3zpQu0xyb6bRK/ujBkFBatQLqjiv30A8V
	 ypn0zn0w35jxypT4Niv1wuvePL1dX5YqIxYudMqYKeC9hO1//Fy06FLO+8NEPXnCjDzRn
	 VyrAqV8Hs2GPZxOVp5O+WegyDYmlRFqj8uqVFQuhiNQVhl/nVLu6ZQ2DaBOFnqR+p5rEb
	 ILO2isqQuFz3J2iGpNGHNy50gxNKT/9zltIOBOs+EvesZtrscF5i5lYRyYk9OQlqyQN3G
	 /Vr7CI00u2HbwBVjYTP/gLJLDhI0+NPQiXMdt0EliZCgjo1gxIpkLFDw3j9v3C7HXUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=hLaLW3cM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.106
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020106.outbound.protection.outlook.com [52.101.189.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867C6606A32D;
	Fri, 18 Dec 2026 15:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 867C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=hLaLW3cM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H3TG97z8rhDq+4YqpoYzDdC0i6qvsvw/Rb+W48nmvlhv9SIRMlUoMvakaixKCTC+f8tNtV4b5kcZKd+sNIw34dhmnF7Fvt/soVe0jUljYd/iVGNSmId0K+Z+H4GlKxcQzCAkyzhGIR02h9lOqWAd+KRyGDXZKpNDkDVl8ayAM1GNHe5FF5h5ku0O9I9AlDHAy8jgqqynfsTEUEZXcsBqZc5/PF4fPPgpwXReSRFVEwSHTdb/ebPxz3s64DlANW88d85xAZFRPSIgVy75GE3VcKyYVZ/XVV42vHlbW6rBooUpiuqZ/31H4E4yXClXI0SExXoyz3h+t9de6WQwT1s1Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jxEzTt6OO/o5O01L0AL/tag6Xt0/W1c3pBv5DJW5uYc=;
 b=xKqngjuI92lIsjjoo/SWW4FbEpfwxTYxpZZK5v26WQKvDffv3WTbrghpXay1A4ggEV8A1o+y6x4mQNkYBgFtJqCN+geZsLz4nLZOyOM8U4zKIhdWqHj+1v9B2rYiRDy/QDYkMyUAdLapWb0uIIUsOssXlwq+2sdJcP9DYfyOmfRC6zcQ3BTGQ8Y3gmjME8RvWeKONiOA1bLFOHAY4Cu5M9pgFvJejqkvaljdvjvlE9rhu/epTBAthv1leBXaI6TvKHyYR9k+qroqQJSYGXvO2Fm6Lok91vYVWVDvWpYXZ8aa3vFnHOoU69HWMpL5rJtWLJ6IzMqARPjlB/4MTdy0hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jxEzTt6OO/o5O01L0AL/tag6Xt0/W1c3pBv5DJW5uYc=;
 b=hLaLW3cMSiSF4xNEeRzVLSwK7n5P+dkVlGMuQ/NAZgYWya4HJ8DBWmmjQdszE0omH9Eb3ltLEFGb4okmBRsoM5RpsntfPjItzcHG9OPPELXpKJlG6xDeZDKYhAUdxuJJZUtaBRrUzX+09I/cXUCW40fx1Pv7kw26URTl2ryfx4N2e+YcTWavzHECLpSzCApa0F6qihbyiTCES8XfPIkg/6XnvCpOrVBTI9LyNlvsuY4gJ78X7nVlz6fmZgDsULg+FB6BAI1EjUr/DXAUhcFOCK7CFelN0Hie7Yyoh5muRdtlxpVgn12cYVfH+FemP5oYnRLBoVQn7Kyw3U0ec4CANg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by TO1PPF789A845F2.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b08::65c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 15:56:00 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 15:56:00 +0000
Message-ID: <cec52f4d-e697-46e2-a85c-7c2d2b043bd4@efficios.com>
Date: Fri, 18 Dec 2026 10:55:58 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 00/58] sched/deadline: bandwidth accounting fixes and
 selftests
To: juri.lelli@redhat.com, peterz@infradead.org, mingo@redhat.com,
 vincent.guittot@linaro.org
Cc: tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
 will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
 tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org, longman@redhat.com,
 ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 shuah@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 parri.andrea@gmail.com, m.szyprowski@samsung.com, kayracizmeci@gmail.com,
 weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0236.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:66::33) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|TO1PPF789A845F2:EE_
X-MS-Office365-Filtering-Correlation-Id: 9223f834-69e2-4131-1c9f-08df5d1f6921
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	o5qZ9NykPp650iEEiw7dSvcBYj40BEYuRbHWjHfqLoCxZbyAR1XYq04H7wMO1bCZUkBOwVsUdeY5AaG4E40xlQhgycdfu2w8M+LIiUeapkd+kobb8R6vQHYBNXWqNw2ts95c9btUc5mqn4tmix/rCWOEQFK/EwpmJWxaqZOxg8YfBOzqjCZw5NYxbkn33tdjs3vdekexkgq4eCpuIlU85/bbuXlDunKhc9Cr9mrIX/tVv6LSxTSovczDGFSNR4qqk+zKRFXDGP3jqEhnvw+h9ZffqHNm6MZMaEa60lmo7PTva6GLhJHQ1oFuSIY0/zGweIf5dB+/fgObvh9i00sDARWD1YqkHHFngV0MPZV8JiQcCRlSLRmoxDMojCVz+rus+HFdX8S+Ofb6rD86QQvQHB49XhxO6kxICrYfRICA7KJWZin+IsgL54/Tl8bbIf+jGi1FSYQ9hf2LDcw7SfTTev8v9dwQop3r2qqN3/9KNmskPIm672/WjFLrKk1r829cMkoUUtia9s/dxFfOU/bEDV7Wi0VNEkuVFndIiUOPUlWdq8nwxv52GvE53WP/lpecM6tVfZDn8jQ+xyGFBxLLH19DlnnXw5jLIbA4y0n0qTU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bnJwZmxKU1gzMVV4RE1Fc0dtNk5JekxBS3FkTnpwaWI1bGpHdXF6U1pjUTJ2?=
 =?utf-8?B?RzQ4RVZoa3RhT0hudjEvWHVMaFg3aWZ2N2kzNkFDUVZ3NHo5Uk9oWDFGV2Zr?=
 =?utf-8?B?eGZzODF2ZUVOVmFweEJJeXltbG5SQWNKU2pwL1g4QTdpMGpRc1c0T0NKVmdH?=
 =?utf-8?B?cWc5SWx3RkNKTmlybys0WkpYb3NiemVBaExKcUIyYzBuNjhrTVAzM3Z0NHRN?=
 =?utf-8?B?emJSUFg2b1MrSzNiejA0b1pQVmZ4TG1Pd1pBb1hiT2hXQmtXRVBWdUN0bS8w?=
 =?utf-8?B?dzFMYkJxclFIcHk5RGRBU08wSDRNcGVuRGwwa0xucFVqNkhQVHNoUXpxWGF5?=
 =?utf-8?B?K3drS1FmL3JZMjNlNnZ6S1ZhT1pRTTAyQTdaZmh3eWJyaW51anphM1pzNFQ3?=
 =?utf-8?B?WmFlL0h2MENpRVZKVDU5SWhmS1hiTnZpaG5xSzQ3bWx1Mm04MVlYTHRpRURM?=
 =?utf-8?B?V1lJUENscTBzUW1jUnRPdk1TRFIvbnUzeDlIMnIzc1JvTHZiNUVFOEZuNlpQ?=
 =?utf-8?B?TEx1bVFlamJFYXc2L2M5YUt5Z2F0QkRIWHBHRWpROExXRUF6NTJIOTQxRi90?=
 =?utf-8?B?NlRoL1JFb0FUV29GOERjK09Zcy9XbFZ4QVlUODZFNk9xdFpqeDFFQVA3WERN?=
 =?utf-8?B?OTc4ck5tMXdaL2JaYWVVdTkrYUxnTEVGTVF4SUY4cTMzOXAzbCtyR1dnVzVM?=
 =?utf-8?B?NVBMb0ZNaGFXTEs4ZlVKVGV5K3NHVGtHRkcyZGg4VWwvYmpOdTVmY1RYMTBE?=
 =?utf-8?B?aWJaNURDNFF6T2prTjYranJmaUFUanlBakFKL3o0NDNnNnMvbE9iZlhLSnlt?=
 =?utf-8?B?WDdCOXNndVNmUjhSN21CclhPNlFEU0ora09GSGR0RTlweTVQOHFBc3A1bXgr?=
 =?utf-8?B?ZExvb2RETkx0NFZ6Sy9kSHRwWjdxSDRPV3ZHUTZXV0hBS00rMm9kTmFad3NU?=
 =?utf-8?B?VUNtZEtVaW9rUU5YYUNJLzMvREtwSktreDJoVFY3RjZRcFdlRFJpSmlLN2NR?=
 =?utf-8?B?UnV3LzU1VmJlbTdETFNOZ1ZTbVBtTmRYcWdqY3hha3dsQjFtQXU5TE1razBp?=
 =?utf-8?B?aEZkeEl0VVRlQXM5RHo1L0xIMGhESXMxMG1nUFU2dDNTbFBXQ1Z5Ykc2ZEk2?=
 =?utf-8?B?c1dyNTB6QXVpTENnc0gwcXgvWG9xd1VJaTRQbHh4MlpVa0VzUGJ2bmJSZmpD?=
 =?utf-8?B?d0IxVWRoMkZ2OU8zUVhUK29BbkRLMGxXOUt4TlJxSXBtQTVlaU1ZdlZXbnl3?=
 =?utf-8?B?czJhNUJ3MnNacVU4b0VVY3F6Q2cxY2lhaHYxREpIMG1hdFRRbVl0TklZdk9N?=
 =?utf-8?B?SmN3UXB1VlliaW9RdldJa0xOMU80OHR4TFgrZERzNFdkd3ZYdXFpaDcwNm5k?=
 =?utf-8?B?cy9WTU5EZmFabSsxb0lLbGNidFBkdVFxcllCb1c2MDlwZnltOWhSYTdpNi9k?=
 =?utf-8?B?eVVnTEx0a0Z6azdJeHFrRXE2QXNqeStZS3cwYU1zS2Y3Wm5tQjFLZHp3cUNo?=
 =?utf-8?B?azVuQVpraGpSSGs5OWxhODdXSHpjQ1JUK2pZdnMvNE9nOW5IZnFSREhPajRu?=
 =?utf-8?B?SDN6MnlDUFhuY0cxdWttSlNBLzZBc0IyMzMyOGlUWThQTXdua0w2RmVQT0ts?=
 =?utf-8?B?Rzl0KytJRTk2RVMxUUFYVUZiQTNGSUJhVi9sQ2tXcnNhMjlQN0dpOEh1SUFL?=
 =?utf-8?B?bEhVcEUwUzh5V1ZMcWlXb2F4NktKQmNxNStvODdEUnRaQmpKaUt5L3lWMDFD?=
 =?utf-8?B?U1lqcnZMcnBhdkRzUzFCUzZJZGlFdTdJenNhTnpyTGRieXo1bk9KcWVqYWxI?=
 =?utf-8?B?UWFiTUtYWVErWFc4STltYjM4MlFSbjFsd2loT1VSakhoaFMrdGI5eTluQnJs?=
 =?utf-8?B?VGtvSU1GVEtPU281VlUvZXJlcUUxOGNIeHNpU3M2Ry9WUVNuZXZlQW1ReEk2?=
 =?utf-8?B?RkliOW9OaVhIbXh3SUFFMHJHN21mWGczckpPM1VqZUNzRGE2NWNBdmFCRkw0?=
 =?utf-8?B?RnN3OGFza1ROeGhKZUYwWkpaUnhjUU56cjgrMk90RjlLcUZUWjRPUWVhUUZa?=
 =?utf-8?B?WXJoaUlLOExOazEyR0dTdXY5ZDRJWlBMWDVrSW00R3pRZmFQbVZJd24vYUN2?=
 =?utf-8?B?emNVM1h1WEZqSk9ta1lvOG1qVEV4alRITXlDek1EZTg3b0NZbE9TTVdFZzdW?=
 =?utf-8?B?azREQ2V1LzJNWkFGRElPRkVmMXNOOS9vcFU4VzNLbFprMjlpeUp4dWVPTFdN?=
 =?utf-8?B?dWJQaEdUZHU1Z1FIMng4QlprcTk2ZkkvQnJwTGtyREdTNnE2SUVnalF2bU5x?=
 =?utf-8?B?TWNZLzRCbSsyaHcxdU1SRjk5anNEMXdkUFNpaFZBeG1GOXZTYzdxNkkwS1Ay?=
 =?utf-8?Q?wmIESSDJAi/UGjns=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9223f834-69e2-4131-1c9f-08df5d1f6921
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:56:00.0001
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w9Aq788u6VavbHAOUXfP5T6BVhLE4ZYtgoRorsVcSWP3DdIFCqRVmhchM6UFwQ7ZiWvi1hCV82uGgDFWT+mQyro8RA60XU5fjefp6xEa3z4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TO1PPF789A845F2

Hi all,

Juri proposed to split this series, and Peter agreed. v16 patches 1 to
10, 42 and 43 are fixes which do not depend on the questions of the v16
cover letter. With changes, they are now a series of their own [1]:
"sched/deadline: second bandwidth accounting fixes and selftests (Xmas
edition)". It went to the same people as v16. v16 patch 11 goes to the
sysrq-n series [2], as Juri asked.

The rest of v16 still has design questions under review. It will 
continue as an RFC series, sent to Juri and Peter, with lkml in Cc. A
patch which changes cpuset, cgroup, kernel/exit.c, sched_ext or
selftest code will also go to the maintainers of that code. This way,
those who care about a few patches do not get all of them. The others
in Cc of v16 will not get the RFC series. If you want to get it, please
let me know!

[1] https://lore.kernel.org/all/cover.1797608828.git.mathieu.desnoyers@efficios.com/
[2] https://lore.kernel.org/all/20261210144311.615876-1-mathieu.desnoyers@efficios.com/

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
