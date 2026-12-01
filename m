Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137879;
	b=xAuivOf3MJAviS+4Qkbxob8xYmpb0kKDuv+U+xs4VQeWXiX3WLnRR3VTXHnPUzHh1vJQ
	 caP50J8aogon7Mztfu2q3OGd/+iZwJlHZP6snfwJdlYKsSAnWnSs8XZfNx82yw22w6d3c
	 weCOmaQpNkbjaB+doW529+HQuHLXKjxN5HzUSythhelAJIlXNVmECBqHhGyQca/Arz/k1
	 g+JABCXcNiteY2l8G/DE0HSlMHI6JH/ZGgwfXawlicVIyZEXj1EcO4NzikYb6efLTMCeN
	 oU5iE3TnuJvzuzW/bhBzO76hoZbELSYsOYjeKQXqzmUBqPSo6suWZaWug3LhqiNKCrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137879;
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
	bh=ajRtsv9TRSY1O8D38cHd2CRXu8igpbq7tDxcudRzYwk=;
	b=3hA9JydrcrS+3OAsW0aUAUPx1YDXyYI6+bV5UazBNnixQgeNRr0Y6tl431of+6BInRM5
	 3BjsByrjpuqjFb7t9PlSNyKCN8n6IWBk123DVGUqfm9fDUOrBMpT4vx4QGclM+/yk3jP4
	 jyk0bas8+IjjgObPJAAD9W/SHCX8IY2spfsBgG+dImzEc+NI0Ij68E8r/Rgu6SeWBSfpF
	 qL+rQtC/8tDRPmiCncizKCecsbM3H7C0ulbFOm4NS1fvJ0sbnaz61C7MLKkItX3z6feeD
	 K/efM2i1/xjEUGKV60rHKsQC09sBwvGWdjKgRSvrmfBqK30jvA7m1/eCCl0q6tEyOBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=BGTWdARW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.136
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020136.outbound.protection.outlook.com [52.101.189.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DF8606A31A;
	Tue,  1 Dec 2026 15:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=BGTWdARW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l5RUctaLPGf7bwRl1hpnRrSftFDj6pxBbHNT3UbnTBMuKvXA3spKDUrs9coeUsxQYHK+BN9ba4xWZcXVYL4MOFikVKXpl+Wi5/rV1n4t35s85su7KRYqeBwYtbNF1qzVd9YlhidgUB70R/EtzZn0/PdHtqcLeLzKywe6RF3Bmo6bzHsOsWYDBJOVl6K19PXshSf8JoJIQ6fhXZBB1o+gqWVzKOIhuOfVze41tONq79MsQYSRvwCr6vbA9Xq7WJz+PuLh6N/kqEiMpNYSTuO/29FayETy4Ys6B7gFUBQ04ykQKEbeevwIFDMH0D4vHlq9D59u9jGJf6qp4XW6dMROPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ajRtsv9TRSY1O8D38cHd2CRXu8igpbq7tDxcudRzYwk=;
 b=SFLVCLs+FxZAmA3BwS1dR+xT3hsVWKq6ZitRBfk3k6JXOvYv2s0M9SvOjYGuYc+27huclt+TrI8V9HqQwVaxSIo/JrQx8ZCCB17AzRAzpBHtEdv5Nezxgf/Zj/Tlk1rVSNqgacO1CI5pfY2VGVrDB7M7+nTgb3KV8ecx+IHtdSO98xvmNSBamKjYsdIWjVA8UY4Y/0+KJGhm47LQXGPgsA5ZUQtwbXklnanVa+cDZHOA6LHOFXQG+EY+cgujfAtXGrLFKrB32NqNYucLn58fg1/YGXF38bmT82pp5YaeDzzCe9RctJ9v+n7WlEchrjRr/Gpm7vXz90OmPzLM/Cozwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ajRtsv9TRSY1O8D38cHd2CRXu8igpbq7tDxcudRzYwk=;
 b=BGTWdARWqRaEt1niDGLgoQfTvarYY9KldRejbLfwkw1Yl8n5jKLhTa/yXvbelaNgK+9qvRmpnyrsZsR/jF6d1M4RTqFMCRQ0XxfS1dFS8lHIob/mZs/eH1DOL5WQCRK2iRnF6fAhGrHD++e90pjsmlB9usoFDrcOPRQv/UtElvAA8LJXy1t6hX65g8vSeXOi7Bwtf2qM2bXKxztttGWypFXFNynxzzk4Qq7dL+UxE77OKQzb1RcoSuToLPwjmYtVJoJfSdQD6imqSJUcrGmhl7r00WahxoeGf210f6JCcsX7tNOM6MrUCnDeggX7MCkw8n8jfITHZBsACwVZJejK5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQ1PR01MB714592.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:c4::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:11:15 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:11:15 +0000
Message-ID: <f05cca75-04e1-4b54-973d-fa4eb5e9dbaa@efficios.com>
Date: Tue, 1 Dec 2026 10:11:14 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 20/43] sched/deadline: Do not truncate a bandwidth to
 32 bits in __dl_add/sub()
To: David Laight <david.laight.linux@gmail.com>
Cc: juri.lelli@redhat.com, peterz@infradead.org, mingo@redhat.com,
 vincent.guittot@linaro.org, tglx@kernel.org, will@kernel.org,
 boqun@kernel.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
 tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org, longman@redhat.com,
 ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 shuah@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 parri.andrea@gmail.com, m.szyprowski@samsung.com, kayracizmeci@gmail.com,
 weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
 <20261130141225.1e78e5f2@pumpkin>
 <777f6ac1-d7e2-43cf-b9c0-19cd5bebf8a6@efficios.com>
 <20261130181642.23d46e0a@pumpkin>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261130181642.23d46e0a@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0008.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:85::23) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQ1PR01MB714592:EE_
X-MS-Office365-Filtering-Correlation-Id: 219aebc1-71f8-4a2b-b749-08df4fbd582e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|260925021311599003|260925022911599003|260925021911599003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	72xsXnly1fATSjYPbDvnKkp6BKrJjYJWb80WafL+XrvwMTuvHmezX6SeIFs9colkerKRStWUPsMIWvZNfso/cEAUAzf7mljNUiDipTEAgGF7/+cyqLXt1e+h7VvYipu6GAWVUZyznAXAs6ou736dMbQtdHRfnfVqzSTD3whF3fgNksCLtB0DVMOBgr8UGtsOJZk8tfj8X3FaIpr14ajC7Xt6kglstD8mL6ElXZvJMxrrsikw0JYUfUmZzcZJ8GJ64mU58ziFN6oFQFuN9CSaFnglazjB52/J3dk4WuJEUNn97kGHl6k/2Nr9uQbposcvXwk5oSi318NM9Vaw+Yv6goFuRBMXhnoXL2Zft7O25tiABLPfnng+YfTeDIMzj7Jcl24nKfcROXCCdqdziOi9qgXTEVz7OHopvytPlIAxVsEu34ovlY/fjjj8DCbqiF1G7qCz6KeLDIpKh5TE6SXpH9auaA5hfxOEtHmFvQwApv1cxkhBpIHnuT7Bnz3J9n+7Uy1E0H/LTTo5PYXISoeh6ttKeqjiW8snJhrDx1HOH0Awo1KqbKHS5bOLaZIZbp6I7Q2WNIVROzMUZ+H6QvY0A/F4e2fWUbfZMwpKvHv8T+M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(260925021311599003)(260925022911599003)(260925021911599003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c3VRYmJPckpvYnRuSXNFc25lUldDdW83czd2WnAxR1FjekdsNmZSbnVGdUlR?=
 =?utf-8?B?UkFWRTNGNGpFTmZxU3NLcWI1Y1JCU0hPWjhzblJQYk1zN3AxNE1QWUJIUGhF?=
 =?utf-8?B?eFYydE9qTStRQUN6UHlDUFRnV09QRkExYVZ5R08vQm8xUUwrd2NXNnVxbmow?=
 =?utf-8?B?L2pxT0tyd2FKUzcwRSttTEE4QnRPZVhLenpRL1pJOFRaWjVKV1RnbCsyMHFF?=
 =?utf-8?B?TnRBTVNOUFBJQWtRU1Y2dkFpTlF4ck1kMEd6QVNRZ051VWRyNE1tbVJZT0hn?=
 =?utf-8?B?VU43bkRtOXhJc1RwWFdRTGF6WmNZQ3FZN1NFM1hwckdkcFpEZUU3bXlHTGJs?=
 =?utf-8?B?Q0FPb0w4OFF6ZlgwVnQzV3NZbzVMRFFJb0Q5OGF1WisvcDAxRXBTTGRBUWV3?=
 =?utf-8?B?MUxQSU9NbG5QN0dIUFUvU3FGNlpCQVBwNDZIalhPWkdFUWhVY0NtYkl6enhx?=
 =?utf-8?B?WmFvVjIwMjQ5M2Z1Q2o5Z0xFQW5LOHg5c3NST1hyeHVVY3ZUdnZJcy9iY0kv?=
 =?utf-8?B?ZnJuSWp6Y1VSRVAva2hpV0ZSem9oM2FXV1k3dkRYY3NEYmk4WUgwOEpJSWU5?=
 =?utf-8?B?WjY0SmFodStpN3hLemRFNTJVTlY1NVB4azUrTXZlL0FiK1F1dG1ZS2E5TlBJ?=
 =?utf-8?B?STh6VERjRG93dzlmMEU5ME1BRjJFSi9SY1dLbS9jdEROVFREU1dnNXlYay9S?=
 =?utf-8?B?VmVTNWk2dXE0TEtaQUs4QWtMcFJqQS8waU1vcTU3aytBN3dhcUFuNTdJeERH?=
 =?utf-8?B?VDl2S1JvcEZkQ1o3T0xIUG13UUpqM0VsTmRPL2lSbUpLaVdpRExmZXJYblNW?=
 =?utf-8?B?bko4N1I1RE5ORXFFZHpDRDlONEZRaWsySDVuUUV6b3lYNGkwcEdUYVB3Smxm?=
 =?utf-8?B?VW5ocVBjYjFjcW54bkp4TE5oZnZtVXRSL3RpbU81eUNSL1RqODB0ZFVyNVVn?=
 =?utf-8?B?M0V3ZCs2VkwyRjloeWpyc245QVVYZDhpN0ZUbzNzOVdXSkVzTFEraGU1RTcx?=
 =?utf-8?B?K1Z3UmtpdVBkZWl3M3RrZlNpdUZST096aTFIVzVTeUFhTm16QkVjcmRiL1A4?=
 =?utf-8?B?My9LZ05HWHBzeURoTUhPRm91WTROMDQwRFVEL0hHK0JTbldZOVZYak9HVFQy?=
 =?utf-8?B?S280cFNuZWJaZHFvWk5jclNpTVVLSTVITE5YKzNNWGdUMlJ3R3IwVEdUVEFz?=
 =?utf-8?B?Zmh0RGxQQ3ZJRU4wbVNIdjZ5WHVFdEwxWnpoc04wQ3k3SGROVVlVMmFENjVO?=
 =?utf-8?B?eVVUbFJ5Rno5WSs4VVl5UUw2Tmg1dWVrcmVKd3FCc3BnZk1tS1RKUDB3azBt?=
 =?utf-8?B?bDMvWDZOb1ZwUWpvRlFjbGJEU1V1T29LWjhhVm4yMFRrNVVWVXFNZzBqZ0dm?=
 =?utf-8?B?UFpJVUZjNFptc3o5QkpwdTN1M21xRWlXaVk2b01ramlhdUlnaCs4UXVma2lK?=
 =?utf-8?B?R2lsNFJ0Z3JpdEpleEZhUTRkNTZTY2hSMXFIZnVRSVdrN0IyVlBRUnZoTFlL?=
 =?utf-8?B?ZENFRm1JeEdtbkRTYkRoUjhaQkxhYXk0RyttV0hvcC9tZEZ3bFNrK3BWTkxY?=
 =?utf-8?B?TGtETWhLZ1A4VkdWVzB0YU50MStoYzREUmZmNndnMDk5SElKUitXOVpvZFZZ?=
 =?utf-8?B?ZkhNdktHbjQvM29EZFVDRUN1Yi9OSHhrVzlLRW14c3N3dVZrZ0ovWTQ5empl?=
 =?utf-8?B?NDBFR1QzSGdOdlZva3VsSmJhK1BKVGdidVpuaHBsQVkyV3pUYmpQNWJ5c0Vv?=
 =?utf-8?B?dFk4bUxlcCsvaE1MMEhKQ1F5Y1hNU1F5WWdIRDFNWDFIRDdyOXRaWm9pU3RZ?=
 =?utf-8?B?WEdaczJQdjJPV0M1WFJaRzNVenlUdEJRMUlPUklITVRqdjY3QVo1ZTBrc003?=
 =?utf-8?B?T0ZidU5ZOEVLN2NIaEhzUlpHZys5NGEvSzlld0FGbEFlQTZRWWFoZ2FpWHpC?=
 =?utf-8?B?Rit1cGJrWmYyRkEyTzB3VXZXR3RRN0xGNEpkWXRPVm9BTG5EUDdMb09SakxC?=
 =?utf-8?B?eVZtQWRuYklHSW9CWERiMEdFSUlGa1Nya1pHQ0wzZ3FUZTRuWGZkK2pYcDEr?=
 =?utf-8?B?VExNL0dSRnhuSklYdjRxQS9pbCtaNER5RHVTQ1JXUGVZVmNtU2V2czRQakVH?=
 =?utf-8?B?dVArUmZNNGZYK29hbXM0cUZYZVo3M3BMQ2FZajVXVm55L1R3bE9zbnF6YU9C?=
 =?utf-8?B?My9waDR3S2xFUHoxMFZKTWpXajI5TlIrYXJyZDhHZDZmanR3dHVXTm5pQjR0?=
 =?utf-8?B?eVRrOTZXZkVBZWFCK2UwN0NvK3A5MThhVmQ2dXFWQ0lLbUZqdjNLcUZEYUVx?=
 =?utf-8?B?OW00WXJwWUd4V3RQUWs1WHVWSDNsM29jWjZCNW1RVTNIbXdKUnZ4VHhPSHZY?=
 =?utf-8?Q?oVaKc4MvSka0W25o=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 219aebc1-71f8-4a2b-b749-08df4fbd582e
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:11:15.7701
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P28yYVv9Tdl81N6ZkkDvT/7QEFrOggmpGIKUYmu9d3aiSuaT2fy5NxEBJtGobXl3oi1nVdaY0JubDTAwloQdvjRniZnzI586T30KFTNjQWY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQ1PR01MB714592

On 2026-11-30 13:16, David Laight wrote:
>> Two problems with (u32):
>> - In __dl_add(), -((u32)tsk_bw / cpus) is an unsigned int. The s64
>>   argument of __dl_update() then gets a large positive value.
>
> Nope, the unsigned int is converted to u64 before being converted to s64.

The u64 step does not change the result. The negation is done on 32
bits: -(u32)x is 2^32 - x, a positive unsigned int. Its conversion to
s64 keeps that value. Take a task with 10% of a CPU (104857), in a root
domain of 4 active CPUs. __dl_update() gets 4294941082 instead of
-26214. I checked this with a small user-space program.

> The existing code is doing a signed divide so can generate 'very large
> positive values'; just changing 'int cpus' to 'unsigned int cpus'
> would also have the same effect.

Not quite. Once the sum passes S32_MAX, the existing code flips the
sign of the value, as the changelog says. It does not make the value
large. That is the bug this patch fixes. With an unsigned cpus, the
division and the negation would be unsigned, as with (u32). So
__dl_add() would pass 2^32 minus the quotient to __dl_update() for
every bandwidth, even that of one small task.

> That probably means that a lot of the '<< 20' should be '<< 19'.

BW_SHIFT sets the precision of every bandwidth ratio. With a 64-bit
divide, a sum needs no smaller shift. I would rather not change it in
a fix.

>> Each caller first counts the active CPUs of the root domain, with
>> dl_bw_cpus().
>
> From the above it seems like that is 'almost constant' so doesn't
> need recalculating all the time.

Right. It changes only at CPU hotplug and at a rebuild of the root
domains. The root domain could keep it.

>> Those loops are already in v7.4-rc2, and this patch does not change
>> them. They run only on the paths listed above.
>
> Indeed - that doesn't mean it is a good idea...

Agreed. They are worth a look on large machines. That is outside this
series.

> Are you saying that either there is only one rd->span, or that they are
> all disjoint.
> Otherwise there can be two updates of the field under different locks.

Yes, they are disjoint. Each CPU is in one span only, the span of its
rq->rd. But partition_sched_domains() moves CPUs between root domains.
Through cpu_attach_domain(), it calls rq_attach_root(), which moves a
CPU under its rq lock only.

rq_attach_root() clears the CPU in the old span, then sets it in the
new one. The callers of __dl_update() hold the dl_bw lock of their
root domain, not the rq lock. So two updates can see the moving CPU:
- task_non_contending(), on another CPU of the old root domain,
  releases the bandwidth of a task that leaves the class. It read the
  old span before the clear.
- rq_attach_root() itself adds the bandwidth of the fair server to the
  new root domain, with __dl_server_attach_root().
Both then write the extra_bw of that CPU under different locks, and one
update could be lost. At its end, partition_sched_domains() rebuilds
the accounting. dl_clear_root_domain() then sets extra_bw again. So
the loss lasts only until the end of the rebuild.

This is also in v7.4-rc2, and I have only checked it by reading. v13
does not fix it.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
