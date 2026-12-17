Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515102;
	b=LOhEK8imn24IHyUMq5vFlGbOoQ7JvGubE/v3hFt6XuvZC4UUxKFKSiBP0eYkXgk2+f7k
	 IUrMNsgyJHVGX3VvD5L+R9bRHUM0rKSEnZGccEcqxxd7gIZxLhSgoKHv2UDut8sktBOwQ
	 DdYR4G9pJ9aRZlAu7lFG9rxfvTCjisY50Z5Fb1kAKdj0HDybl22Xy8/45xJuZ6T0Hyrie
	 zWxPhQTevg+LUYJ/8+cWcK/XHGBXBLNIRiGyx4QtYaMb/r+6g/TMrV+y9bBzGUsnJj6fd
	 BQ3VFwq8Iu++Adk2K7EwcA8SUU0XhNo5kC/hPOL7OmQW5TA2igOyWyumzhJfo1dhC+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515102;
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
	bh=Rise9D+sgdV8USqSm0wXrct9eIeeUgn5leyZHG3dSi0=;
	b=IgrRctfcvNPQCMKkizKLT7A/KLE1bl1BkkGbohMT1cpzT/LaD1xmpPKywJV8qNqIxkz8
	 t482A68N388Qc9KuHoREJumQXso9zr5IiwR2IEaniZ4S/+x11uJQAYi2lIOJ+dVeKldaX
	 Kjqm1exbUpB4BDsGkOCt6uXFGvair3XwVkDZWDV7KC2CAU3PGZaWAZZ70oPymyqf4cmPU
	 a+YOpYuBAXB3wVPiJTj7SNq5x41Bu2Q/0r0dJfQU3Nth0YmDa340ie0rajW8Iaa8tp0oy
	 3ZJQBAArxPIOwGlGLnZI97Y4GS8mwaPITI6QXRrDt+Zd/iSoFX6cmctkpFN6Xvb1wpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=D0IJd35L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.74
Received: from YT5PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11021074.outbound.protection.outlook.com [40.107.192.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD474606A323;
	Thu, 17 Dec 2026 13:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD474606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=D0IJd35L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=srSgBUe3a5NVLaQ264bcGNfQcckdQjMUFE5iit5m4/yOCSWCC7pmvapdN3Ex4iq84Ku/vNqI4iEhUlRuPDZ3azhFgc41SmIgBtL29rW9dF5gqrBibKqTZvLFXVXOHmViilNRmCIhP3xW02Qbt8t/0Q6FCtCqKHISHIJSlGZrzzoTsdOQR/kCRgFEgX/9idckO8XfXZnkBNl3E3HE3FvaM2DbTgorJyBUWhcL2i/Ugr7m1LQCW6bkLJ67tlwKiismQIZqjs3YmzDfIFxolw12mA187QMjI8x1kMdrZUJVpRh+NOP/tbrqJjXABUP7670iLMkMGTgdjTpvd0DiGW8EGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rise9D+sgdV8USqSm0wXrct9eIeeUgn5leyZHG3dSi0=;
 b=UxftyHoSDOO/oQE8oa7+XNLViTKC3qp7f/54n9rR9AYCPf0aZS4EDVam8HBj1j46SRvUYMbyWMeX275IVuf9nkOdvY2IcPs2xqdqQIMzRzvB2tRGjkRHnvhyf02spHzmG6q3wM3SSW7FvdV1RP3xZV/fEMX4ogbrNmFzb+a/ZYaaBANjUsPq5ICSItQhV7htg7VWBBU41a4rIV2ePM5iJrkkTJlHz70wun2sfLttpJXb6RvOLbI21sulW5LfLFrBlIOeT+Y1JzmxqJ4K77hEm3+oXyE5GYYu58EVju7YdqxTf/u6hwBvx68Fv+RrL0vAzjIFwziiUOyNTgSFUdKC0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rise9D+sgdV8USqSm0wXrct9eIeeUgn5leyZHG3dSi0=;
 b=D0IJd35L8r4DByvyGTiN84zKQlj8jMwQljvwAgBIzzVCpRsXTQFfAN+Sf8Kv3UOMeBeBVIhGmAr9JwRnKWwWxZvORHibOO5dD9Lb4Ty73BLg0+3oyevynrK4VRQImaPGjukRrQTxzQWcxCGB+n2fgM8daPKEompx7azGUlTFB3gwsPNufa2/mkMVOSUqEq/HvL/uQ5MfnlXklI6DO+dyimT6VrYmndPyb2zKfVawM/DpsQ6HT9FzhoedCqYmUj75OjRnwvYDSC5StmYKZDStj0ELBE+9WXYt9upKA+sWZCcFdnTxrpSglv6RJ/nZQIO+kvPWAvA2NYmtjo5eTq4OYw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT1PPFCE6D27FA5.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b08::58a) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 13:44:58 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 13:44:58 +0000
Message-ID: <3017d71d-c317-45e7-b9d0-839a7f56aeb4@efficios.com>
Date: Thu, 17 Dec 2026 08:44:56 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down the
 chain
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
 <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFAVM6krV5w6oDw@jlelli-thinkpadt14gen4.remote.csb>
 <fd14cc3f-67ec-4714-a9b1-034b28a6daf9@efficios.com>
 <ayO-mwcdEeex7ks0@jlelli-thinkpadt14gen4.remote.csb>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <ayO-mwcdEeex7ks0@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0094.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::22) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT1PPFCE6D27FA5:EE_
X-MS-Office365-Filtering-Correlation-Id: 011be525-6796-4e3c-21fb-08df5c43f09e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|7416014|22082099003|18002099003|261026140227099003|10067099003|261026121527099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|56012099006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	gpc1qcCWILIlQoVA1iRJFic0uVEmldqv7yhcS01lj48TGTipzGZ9gRanmY7QBu3gkoVU9bZG5hkqbonoieP7S0j2NDv0Rnr4uq2EtHdog2Ij+NglBomuYjFSp0i7OR0b/a6BkcC6R82FQpGkAoDxWa7qt4QOT2K90rseu66odCvo72NZJsIKjKlWZLRLOY2VUq3o8li+HhRFpVxFr/OKEdTheSMs2NrA3JQCA8qVmUUow2lrmb6frQ6zm4/jcCQikcwGCBqi7du2Kg4mMSfopRK4I9kR4jL7jI3Vi7plZFPs54YiENmzmgA0TTtRjtWu0Z8VaNvkUGTcudQPhfcbr8/Ujj2EPXlsoyH6VmQUcot2XJtNGsaLb+NJ762OsejG+BgAOKWmmly4jnBcW7MqBlBu1mt9iisQ+4jMTsv6NeQYRgZOLMdtruApATRKeV0TV6gxXeTWKsn/90xzHPlZEJi1TIq3FdUuEZfzwRHhu5Ue5DfiywlXQ+/E9AaqaIxZP2sfh13Skl88ufl2nAvVp9OOs6hIw4X6qWk3bhgXqzcFz1ZEjCTdbfnxL0e5+f+rM5FOKqtSpoOAoTtPzT4fA2VeHiuSV+8fVQmHqlK7UZE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(7416014)(22082099003)(18002099003)(261026140227099003)(10067099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(56012099006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q2N0NkdNSVlnUVBBWDNEcTVVQVRJY0tjK2d1T3BBUG9CT1VLVHFpcEI0cXRN?=
 =?utf-8?B?RXloVEY5MXMxWkdtWVhkY0YwWlBHUTJiaE5VL1BsYkpZZDRVZkRWN09LV0xW?=
 =?utf-8?B?R0N0OEJESGZFbkdtek95UzdhNytxM0d1Wlo2K1pORldDRkR3RXErc0Q0TVhi?=
 =?utf-8?B?MWIyS2VIenNVL0Z2ekk1T3VWZWpSSlZnUC9lNU9NOWFJZlFuclJXd0F4TnJy?=
 =?utf-8?B?V25wVHYrTUNEeTBCM3YyMUkwM0dZMFh0RVZDSEtwOEU1MWVucEVCT2RpT004?=
 =?utf-8?B?RW56NVBaVStvaXRuZ0gwaXdMMEpxWDFueUFrcFZtK2x4OWJlak9HMzVLL0ZH?=
 =?utf-8?B?dDJCd2xtLzU5UzFFci9uZzV1ZjJON3ZaalZOYTQvV013SEdmeldaVzFVMVUw?=
 =?utf-8?B?VnVpdmdHV3BzSzhTR01sRHNNMXpNZG1tQ3c2bzZ4bFpaVTRnRjZkSkJSSm8r?=
 =?utf-8?B?R0NsRzMxRVR2ZWRrMUtsTm56TlRtS2dONGtBTjBLOWViVDJmK0E1N1BoOFUz?=
 =?utf-8?B?bWg0VXVjWlZMbk9zeWl4eTNXZXdCcFdkR1EyUDRkaG8vdjdqNkZIVjI1a1Q3?=
 =?utf-8?B?eTB0THZmNURRcWVTaHE0WWRiUGg5S1J1eTFsLzczY2pPY1lZWTRWOWU3YTlj?=
 =?utf-8?B?ZzBvTDZUV0ZYSHpnZGV4SGYzTDhHK04ycnk0SnUxNnk2OTh0ZnpaL0wrUXZG?=
 =?utf-8?B?R2g3Q1BBYjB3clZCdUl2MnNBUzM4eXRwS1VxT2k0T3F4RjQzdGZ3eXZoNkEr?=
 =?utf-8?B?bjgrOXRQcDUveEJqRnZPcmpRU0RsNXhGdnd6Rk01SlFJb3lmYTZYaS8rcEtI?=
 =?utf-8?B?azZrUDh1ZHB1Q2lYZUhOVjRnRkdTTlBBL3lrTmVjSnhrblY3SkJBMWsrTHRQ?=
 =?utf-8?B?VTQzN1lxOHdpSitBbUFjMEpNRVZlMHUwcVRPbEN3NjhLN2RrazVLNGYwcWRY?=
 =?utf-8?B?cHRSR0VUbU5KcXZpQzJXUkZhQVYxNnNhS1VEcnhDZTNVUkZkNFFrVzZQU3k5?=
 =?utf-8?B?QzZaRkd0VWVsOUR1ZkU3VWYvSEdRbFhyM1pNZk5DYnJ5a3pIZ0wxd0JIdlNw?=
 =?utf-8?B?RndOUlZ0ZmJOSVhqTWtTbFlHM1ZDcmZtTTlwcUtzYVVUc1pFOWVwSDZYWFVu?=
 =?utf-8?B?S1RqT3FROHdUVXB2UFBZQlFFRWpmRnlzQU8rNGhoTGMyZEwxcGwxRm5OaGtw?=
 =?utf-8?B?TjJuS05zbVBKUXNMUVVVeWxaU3NTeTVDWW5CS3FCSUpZLytqaUVBS1lwOGk2?=
 =?utf-8?B?a083OFlCV2ViN25sK3FwUHRwNTN1MVNJSHQ3Rkg0azFkYWMzODdrNnZtV0tB?=
 =?utf-8?B?cElaa0swZW9YSWRVc1U1c0g2MlRSWU9wZFFFMFlESnRCVGdKaHlhVmN6aFU0?=
 =?utf-8?B?MUZFL0hndENybVErSVJ0MU9pRmpSMk5QZGxkZjBaZ1Ztd3FBdUVxaGtQUUZB?=
 =?utf-8?B?S1h6aDh4Vno3VjBjVm9ScDc0dER5dllwby9IWkFBMW4yL3pIbWZKMmVsbzdL?=
 =?utf-8?B?ekJIY0o0dTFjdy9KaTNkNkE3SlpwNjRsbks2WEtXd3FhbmlnMmxVU2tIUFBY?=
 =?utf-8?B?VlV3RCtpT2RvZG1BZFhXRy9reVZRdDJOVFlSMEo5OW4xeDRaWXZkZkZCaEtZ?=
 =?utf-8?B?NE1jZDU5eHJyOXFUcy80eFRpK0RzdFJScUJyUmU2bWNGK3gwdk0wTXQyNUx5?=
 =?utf-8?B?ekI2SGlBWlZQNTlMWWNCOC9JakhHenRBMU04VnllUy9RQlY5R2lMc1YxM3ZT?=
 =?utf-8?B?Q05RazJyck1YMHJFSTRYbFlCcFgwanVYbDRibFJHQzBXeHpleEs5RDBaMVdy?=
 =?utf-8?B?QnBaS3ZVM255Q01idWFVRkZONmdxNWRFOVV5MWI1UGtsYmE4RzNBMGJUeDlK?=
 =?utf-8?B?SVExUU5jcFY0YmcrZEswOGttU2ZNdHFOTVl0V2F1cUhkUERJOEhHR1hWWVJm?=
 =?utf-8?B?OTc3K2pHaGhMUDdHWVJzQjFVaFo1YW8wYnlCbVJHRk95OHd5VDNkTy9yZ0xk?=
 =?utf-8?B?RVVjQytVT1duSHlQT2tOVkVRbnhNNG5sRzdLeHRGSkxzeVd4M1hlV1NMVHNX?=
 =?utf-8?B?K3diR2t3dllSUVJUamQzSHZ5R3dIZnJoeW0xOTlsUWs0WUxrdElMWGNiL1hT?=
 =?utf-8?B?M0NVcitHSGN0NG1taU9xUkNpUnVNS0d1aklham9pRCtDM2hhMmQ0ZlB1MytI?=
 =?utf-8?B?RUpiTTFKUFFybitzU3JnbkN5Ym1veXlRQkJyUURudmRTZGIwUnpXdmdiUkNJ?=
 =?utf-8?B?QjBkNjU5R2hEZnhMNmwzNjFWRTIxdi9IZjhOTGh6S1JTall2TVhvcENLajBh?=
 =?utf-8?B?OVhJaERLcUQ3WjRqVWxOM1pIdFEwRHdqRG8vYU83ektUVjVXdm9uOGFNZ1pH?=
 =?utf-8?Q?VllUh3UfxZMvPfX0=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 011be525-6796-4e3c-21fb-08df5c43f09e
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:44:58.0565
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cixrZjQGd+y5ul4SYT4b7rxfHRKn6H49rVrmoeb2BI31henA0oQf/ebODNni3CaQaxXabcpl63DyVZQ+qaYf1UjrWMtLVbkkSumTw6zcpdg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT1PPFCE6D27FA5

Hi Juri,

> I found the changelog a bit hard to follow, mostly because the checks
> come before the chain they apply to. Below is a reworked version: the
> example moves right after the first paragraph, and the rest is a
> little shorter. The content is the same, except for the cost paragraph
> (see after it). It carries my Signed-off-by. I left yours out, since I
> changed your text: please add it back if you're fine with the result.

Yes, it reads better. I took it as is, with my Signed-off-by after
yours.

> If it makes sense to you, feel free to carry it as a separate patch
> after 01, or to fold it into 01, whichever you prefer. If you fold it,
> the last sentence of the cost paragraph needs adjusting.

It makes sense. The next version carries it as a separate patch
right after 01, with you as its author. So your changelog of 01
stays as it is. I tested it in the split, with the other patches. The
reproducers of 01 still pass, on one CPU under KASAN. The deadline
selftests pass with and without proxy execution, on PREEMPT_RT, and
without cpusets. kmemleak reports nothing.

Can I add your Signed-off-by to it? Here is the changelog I wrote for
it:

sched/deadline: Do not refill a boosted owner whose donor did not change

One priority value covers all deadline tasks. So rt_mutex_setprio()
never returns early for a deadline task. It re-enqueues the task, with
ENQUEUE_REPLENISH when the task takes the donor of its top waiter. A
task with no deadline parameters of its own then gets the full runtime
of its donor again. The comment of rt_mutex_setprio() says that
callers only call it when the priority of the task changed.

The previous patch, "rtmutex: Do not stop the chain walk early at a
deadline task", changed that. A walk through a deadline-boosted chain
now calls rt_mutex_setprio() at every owner. So each walk refills the
boosted owners, also when their donor did not change.

Any FUTEX_LOCK_PI call on a lock of the chain starts such a walk, and
needs no privilege. A SCHED_OTHER task that loops on timed locks can
keep refilling the owners of the chain.

Fix this by returning early when the priority and the donor are both
unchanged. dl_donor_unchanged() makes the same choice of donor as the
boost code later in rt_mutex_setprio(), so a change of donor still
takes effect.

Tested on one CPU, with a SCHED_OTHER process taking a timed lock every
50us on a lock of the chain. Without this patch, the owner at the end
of the chain was re-enqueued about 45000 times in 2.5s. With it, the
owner was re-enqueued only at boost and at release, as before the
previous patch. No missed deadline was seen without this patch.

A backport of the previous patch needs this patch too.

Signed-off-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org

One more thing: after 01, the kerneldoc of rt_mutex_setprio() is no
longer true. It says "Call site only calls if the priority of the task
changed.", but the chain walk now calls it at every owner of a
deadline-boosted chain. The comment added by the patch above says so
too. Do you want to update the kerneldoc, in 01 or in this patch?

Thanks,

Mathieu



-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
