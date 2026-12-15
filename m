Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797357407;
	b=nhH7Q7yLzuD5l7o8VyNUgialPhtM2/rE8p+94Gh9+T8UO43tohB2/uABqW4TjsY/EbRh
	 6iJqjBnWIzVKBcig46eIJWFNKGh/q+dDlkesJXIe+2ujnQyyIXhjgJ58mgeb0/GS8ZD4j
	 4Zz79cWGOS5+Ih0danzarMfTH4ltYG5O3Dl6kGplhmpga3bL+qX+aO5HFwjvjbuQRSDBv
	 qKGY1RhC9XBucy8eEeJgoBXpTW4Fj+4h6qFVPZh4Ef4lp3SvwDUdjiB5I/MR8ppLUI1m4
	 x9U9TSZD4FYp+03COz0uTo13EyR/Tp6wKT9AtcKaw4omCsbgjY1G6Vy7znNn2UA1snw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357407;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=WZKkK7y03oBjB++MXdjDdM7fCHyX71naPHxWdvPtqwc=;
	b=fBHlHJGM0SnPQmnvlZsRzQKYbNinWDjNRU+thdDebGGsrpC9fIpLAXOgUjEFx+9BHnsY
	 m9DTRcBKluq5cBF2BdD7bHH4ebw1Pg8swYu+LJLoq+T3SkkyEwxW8+1WnA9yb0z6Y77hU
	 eiszUaZRx9mi7M66gdWYr/lKdmm9DHwoB8fRildjsrH0TRiJPNOLjbiCqxJMsV21YmCXF
	 dtDATINCwg+K0UhZlf2w44x/6iNsAt4qHKzvzUJW4tb8KrZglWO3EcxKt2oWIh6JKPEsN
	 VSeKwNxJod0gvg9TEAADvk240RiCE9xtM59PaUxeoWubTkPdQhVwkXLs+2v+UwMluCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=db8y6uiF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.137
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020137.outbound.protection.outlook.com [52.101.189.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A936606A31D;
	Tue, 15 Dec 2026 17:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A936606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=db8y6uiF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xX7DyZXZHdyx5RZ2VYtWO/6+BwV5i0vQFrg0psJIzckMay+GauU8qtUKdSSsJPjquVy+yOEnavyzAAAxtRKEyDk8a0FENV7GtNLygHFs8rxGUujHRgwIxrS8RGMMkTHfLutlc8cNequGxMIlG8zYi9kriOePPHAu+30ZHsKASXmqY8aFWvMQxec1/kURPhZW2rW8TZISfAQBTGuyzljbAPiUnsU8XreI1V6nXoOTpAaNxt9H6wuq+R1Q86OW8Hm7mizWVmynpFBHDNoNJI8izwVLfLPqbL4AW5ZZ+DPuCVYBUICWTIjtWabDc8u6VP1w0wgSEboxj3QoET+I/2IPtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WZKkK7y03oBjB++MXdjDdM7fCHyX71naPHxWdvPtqwc=;
 b=ppMBCxKdvF934VkwIGD+2ObBQF6DgeOxzWT6hR2BZ71rS0mfHsK0qGfMTxv9oUCA8MAY7fmBoZuwCvIw9Wv5i8AlAchKOVF2B9Hpenb1YvoXFmLThTE/+BnMo29CckMVwbftZtp6jbF05LmrhgBwCa49Q09XZYcLXUX3i9WgwQtIEp3IuQC84ejphrMSprRRyNAZOTmu2mcW+BunIzCiuYZ2QJxm7/Ekh+zVvBGFQ8R6JwRrrMLPNNpfJ/wlgyhLzSsx907QG0nBab4wRpWuL/nJefPmcfKbA/TUgdLhSlH6h6BTxfsDrVfTvSXUIJyL5iqXiGYwYlq96whm+biTqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WZKkK7y03oBjB++MXdjDdM7fCHyX71naPHxWdvPtqwc=;
 b=db8y6uiF23RT6mgP+K56+M89roFxmjC+pPSl7HX9SPbl+POqGYh9GsURUajJ00yrRbq83UlE5DjL3SGzmkMyBZkFiYTwQGWvDCvWeugeU39xUmWPYYXOC5733RdyvygvnUHLZGZgEywxRXTc+n5cznH6/m7oavdZJH++Zph/FfX1Z2tcDJEcxWQbTeSdRgpHdNEWW7BwHXrVdmQT/spZ07L1tgUX2TAAYizjhHBzUmYl0ZMh9JCN25wgqWT4pk6X8ir3DtM/Siz55Vt7e+plyYayW+ptecoE8xJm7wjsE6cA/B99P5xWkSgHjuKZMOxRRh7I/+jOpUBBwrPn+c+bZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT6PR01MB894647.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1bd::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 17:56:44 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 17:56:44 +0000
Message-ID: <9f2e480e-8ae4-4c3d-bfb3-fc4c102f827c@efficios.com>
Date: Tue, 15 Dec 2026 12:56:43 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 02/58] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
To: Juri Lelli <juri.lelli@redhat.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
 tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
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
 <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFRhPKS_LTS0dRm@jlelli-thinkpadt14gen4.remote.csb>
Content-Language: en-US
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
In-Reply-To: <ayFRhPKS_LTS0dRm@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT1PR01CA0116.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2c::25) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT6PR01MB894647:EE_
X-MS-Office365-Filtering-Correlation-Id: 08dded3c-c4e9-4353-58c2-08df5ad4c814
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	IXJg8fP6Y8EmDx4pNFLbECAnL6qVLf0hkvDR9BHamyHfBvk8wMGP0wGETLzox8f3yIt1iEsCg8zDbTOh7is0nunlEvg4axwzSrPtZJj+j3+uS7dFKRh371tL7RX6a93lSslTIgCFIPt0/KxVyCICNey+CsvB6b0tcI4It76qMH0xpTm/jasj5abtbjFfUNk2vdJyWmGW2aR7SeTvg/7Z8MuXN/O+D9WO5sQrAyeaojl3Fz1J5OMzF4uFV5/UyWo+0GMt+6XAU3ZLexcjO+2LIFX9H1lPgKaAJaBlQOLA5kxte7ucMGvNLSyGimfmURBOY75swHNA2Krbbqb6vkBtzndjCH6ZJAUOYo/lO6oJMHHck1k/K85Aav1QioVhaCjpesE7gJ/WbnrIL9wugz706+WBLJsu0aQ5hmM++MqMgDTD8TdnaHPekmFOOG42K5nHb2DTtuvrhcVSCW+F8uZrPUPHJj/aIc7IIaHeJPLo7wFWOikhljLM0L6n5LpEdG4Zg8EmC8aZXskC0VFqeCRiVeJawqVE9CS9y7VhPKtf3p6RI2F41WG3lwgKdYd2728Qkoa3/gxt2NPZwZzPiPfYnzNykvmDRg00X4UsHmVfJx4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c05yQUpZOGhWWTB3QWRPSjVtQXh5M3R5aytSNW1YNFVyUlhxS3dtLzVBMjRY?=
 =?utf-8?B?a2duZ24xM3FNRVpFR2w1UXNYMzZPdFFNY1BXRzFTdTUrUDZQakxqL0VoaGp1?=
 =?utf-8?B?cEYyNTlIMm4ySlk3MkFGeS9xRFdYRkx5aVpQTEh1cTFhQjF1dFJBYWFtS252?=
 =?utf-8?B?czloYmY2c2krYTBTQjVnbEN2REZzR2ZpVzBIbndxQ29kZi9INUltSitmMGVn?=
 =?utf-8?B?VkpDTXlpWmdtSTllTjE2RTloZ0JRNlBlbFAzLytZK3AxaUNzdWpPRkV2ZEJ3?=
 =?utf-8?B?R0VsbkQzWmNVRVVmdWhvb3JZQWxmeTA5czlleENuT2xOVlM0aVJYS0RKT2Rp?=
 =?utf-8?B?ajMwNDNid1A2MW1PNXgzdmplRVNMeDdkc05hUCtEWTQwaFBoa1BsRU5CTndK?=
 =?utf-8?B?VWh6WjRMcDFUOVVPV0ZXbGZmc0hjMTNwVXRBOGhSa0Q5QUtpNVBMcXY1ZjRw?=
 =?utf-8?B?eWQ3UDRyRU4zOHB6M2tSUll5QXZjZGR5ejFFNkYySjNsR1ZDSE1DT1YvOTlE?=
 =?utf-8?B?MnJJR1V6MnQrOUpINy9ZajJrZVZqOXYzcmt4akdWb0lKRlpaSGF3aFJ2bFEz?=
 =?utf-8?B?c1hUcXRka2pzWW1VWUV4dkcrRmhqS3M0eUhmaVBqT3VIUUNYMndsTDZHdzdy?=
 =?utf-8?B?SkpoWnJkQnJZWmF6UXl5TEhmemp2ai9JY3ljcC9HdVFxbjhNQ2I0WmxDUk1p?=
 =?utf-8?B?aUZlUWJmdW9ZNnBOOFhEdlhZVWpPOElTSUszWFdyd3Nza2JiOHB3T2UrbU0r?=
 =?utf-8?B?eGRMSXZOd3dJb1hrRncvTE9lUWNQOWJkSUttcFY0TjlYcXFZQzBiSHA2NytU?=
 =?utf-8?B?UXorR1JLd1RmYW9YWWFTQUVRU1dxWUltNXAvaEZUbTI3Y0Rnd1hwTVNzRU9P?=
 =?utf-8?B?UzYwSllBWGM0V0Npa0dCVkhhZVgyV0xxaEtFdkoveWQ2NVpzVTNkUW5uQmdL?=
 =?utf-8?B?TE04Nm1NTFpjajhMa0Z0VnUzYkV5dkRlOFpYYnRmaHlhNVFSM0J6MllYSTRU?=
 =?utf-8?B?TDJ2THZ6cU92ZEhCbnhIWTlaSWoyd2c3K2pFRVlMYUNMUWhqZWZmMFZSc29J?=
 =?utf-8?B?NTJtS0dPcFpzY3d4VXpuWWNrai8yM0dTenh1aGtlVFNlcSt5ZE5lbVJMWHRS?=
 =?utf-8?B?c05NbDZKZ2NBbHo1ZzRxcWRxSFBsSFF2YnZFRnc3Y3pJOGo3Zll4ckRGSWZB?=
 =?utf-8?B?MW5jbjdPQ084dlBBNGFsdVNuTXNyL0NRT3N5VWIrL0xBRFRQb3g4S2hvMmVX?=
 =?utf-8?B?UFh0NjZvOFRNbGlabUFFdk5CdENMSGtQSkZocXZNUzN1R0ZvV09vaDBMNDV4?=
 =?utf-8?B?cUs0ZDRkejl1SnkrVk5RR1FkUG5MQkdkdTVULzQ0M0RoekxwNlVJVFh6U25Q?=
 =?utf-8?B?WlhTUjdaNnQ4SHVwZGllaFRJM3VOTUNBQStSaSthckhKMC9sa0dEUm1WTXdU?=
 =?utf-8?B?THVvZ05PazRveGJPTzJ3MzcyMTlDNjl5ZWZFWXNZUm5CSGV5cFFJTTVYcHdI?=
 =?utf-8?B?M0lFb1Ywd0RkTjJqNmpPODRKSWtmbU9YTUZpTnRhNGorOHMvdmJHMGZ0RlNW?=
 =?utf-8?B?a2d4UVV4L05hbUl0N2hZbzg5VkRmTDMzVG43VmJHSFF6U3ljYnpyNk05eFEx?=
 =?utf-8?B?K25IbS9oLys0elA0NGVXeTg0UjJWM05lM2UxOWdWdnhaNmJhRHNxTWNZQVlU?=
 =?utf-8?B?Z1R3S0RxN000UXZCckRTM2U0Rjl0QVdmdm15bXhoQlZKWTA3WXVyWXRrc0J3?=
 =?utf-8?B?aEdyMWludHljWjZiNWFBaFhKYTdqa1ZjY1lpcFlwMm85OUQyTDBvNW9LOFI2?=
 =?utf-8?B?M1A3K2g4d2FDNzFENVl0SFNHYnRXQThMTkM1b3FzNnpMdnhRVUZNYUR0QVJB?=
 =?utf-8?B?RkV2UGdNWUdHQ3BCZ25QeVhBc1UyM2wwYzBhM0wvMUZPREh4S2FycDB5bVY0?=
 =?utf-8?B?NkFBUkN0Q1Fwc3RWUG5kNWFJcjlNNVozUGJzMHM0YmJwcmdXZlRCNDByUGlq?=
 =?utf-8?B?Znlqb1o1anF6QVJGUFIvQm13V3ZaUjJpb2lsaUpvbFpISnp3MkRkN243OEtM?=
 =?utf-8?B?YXJLdThyanp2dlVpZzN4NVRMaWQyT2xTU3owenlSa05heGcvVGdFYUtlRXha?=
 =?utf-8?B?NnRFazJxSTJXaGtsc05Ga0R0NUFlcng4bmZQb3BIZXhhQ1VGNlVUaStsT0Zp?=
 =?utf-8?B?dy9SSUJsR0JlZnd1OTlJSGlldXJvaUNGUFp1TkRZRGZVV01ha3FNVlgzb2gx?=
 =?utf-8?B?K0l2NVlQem85VEpJNThLU21sRjBMZVZlOFUrVTJMd1RmSVRoNkt4aU1SSmhP?=
 =?utf-8?B?UWRoUGxIYkY2K2MyK1ZTZjFwTk9PZnBrYXdySkRUeXdtVlVoMC9aN3JRbzRK?=
 =?utf-8?Q?4q2oXUHYEcqcIHzU=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 08dded3c-c4e9-4353-58c2-08df5ad4c814
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:56:44.7087
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lsYJswdmaRE5Ik8DIeuJI67Y0Gtb+4a1ITkXcC3r6ONZWpPEMyGWTkuRB/cjPh3bXtVykqRmGwN0ccPAnXsotrjWu6QpCTM/UStwlAcLuX8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT6PR01MB894647

Hi Juri,

> Nit, not blocking: I found the comment above dl_set_donor() hard to
> follow. Maybe start from the big picture and then go into the details?
> Something like:
[...]

Yes, your order reads better: the purpose first, then one point per
paragraph. The next version takes your comment as is.

> Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks!

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
