Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797364806;
	b=NOJdipd1qKx/lcchPuz9XcSCSDEZ5/ugMJE2J1OFXGXIkmkLJfhLPyfkqVyE/DagWWxw
	 aSL/R3GRnODHCpYUfyAnkzBL8BLgDv2hbsIgkOXALr3GggDbvwR86CuRuajOH7RSWb3dL
	 PUz7a8OQCyuEPEZZqQXmVrmI7990LfopKbiCaZfN9NH6F10c8fAk75z/eOWAidcL/e8GX
	 tp2Y4+A/+u+qKMR+bantiEteSrQlff1aPtZuX2J8+n7+RZRqzXL/xzZSVwJ8VovFZeTtP
	 PN5YfxE2noWoUapk2gDfqVtYkSENzQR2j+an2zKf51nwGX/aLPDBGnjd2gFE0DYy3NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364806;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=K3+MrmJXv9xZ8zRsG0L2/+pjQ0iVDq/ioIEySgHwCQM=;
	b=Hom4BBRVWTv0k2KiizHrwGTmOCb1G3ELzURMDTxrXdpr7Cav6Irg1txZdElo2mD8A8mQ
	 UuXLgpHpf7ktGmV0z6JD13v9BtrJf4rQPdvaJCJV3oa2YRu1ol3rngbLIwXsi2ssZhIYY
	 HqXyHI/KfkpfN/0lMha+t7NiCWBGjVkFJzu0ES8/4KDZs1Nn+oWhFvJjzo/t1QmrLYuOr
	 jvxhTCDlAAqNulqHCO5LvpacVzGeAXr13z5DTgULAgBbU5aZM16oEeoPEh6FL65YniyPu
	 XyCDI5mUq0qNR5M8yQ48wIwwVD9KWAjqv9cDfN+CW83gLLH55JbVz2Iv+2JMR4UvwWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebius.com;
	spf=pass smtp.mailfrom=nebius.com;
	dkim=pass header.d=nebius.com header.i=@nebius.com header.a=rsa-sha256 header.s=selector1 header.b=YddIfEwT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.120
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023120.outbound.protection.outlook.com [52.101.72.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F375606A331;
	Tue, 15 Dec 2026 20:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F375606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nebius.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebius.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nebius.com header.i=@nebius.com header.a=rsa-sha256 header.s=selector1 header.b=YddIfEwT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jkO7Xrs7bBhTX+y6GBV792JGHVnpMLXjakxQQ12iL3yFuy8Q6CSyKjwYaXTIl59r36cBI4LMnQy0+M+dEfkGGsTzgVJPYZPESRuBDXZMWR6u7GKHCwhAxFw6RN+Rr40IibL7QwQZZZrd5TQPYl2rzUsuZZ1BDXQOpd1yK7gK+ZijllvdauFpM6QmSKEieWwVjCYIdAYewziwyhwnZGlJzIKw6OdYwSCzneCOuQ6OCmUgvvKAEKeQbQwOt2ldmg27RVchdd9r1lJDwJPrb2Fgdj3X178QjOBQjAADkrQ/zcUZW+Y0mhqBuU4epH6uF8OP5zX9g0egubz2LPYvXlk0tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K3+MrmJXv9xZ8zRsG0L2/+pjQ0iVDq/ioIEySgHwCQM=;
 b=blDkubsthw8OmrxCIGqWrwxAd1C29xoAQZvAVeyRQ6oICobPwpct62+FlgC2vy0dHDz3wyG79pu03Metq6uLb4BnQNiPTCoSHtHQEHMW/2Sa32qqWY3J7blruU7tMOxyGiDGPE0Zgk/gz9+7J50qwwhD208N2euN2XmhRqe3JXfEjMsvgVd/ssbQ/8g0Dmo7hXpGkW1MDg5w3WnaUxZ5Nf+I/lg6n3JmIO+HoJ6YQnOjHTZkjO+l7am4QszmcnJV0DgnynipyvyUJzNy0Fd+M/OnoKnz+AVQ8DhRokT7Uk+0YcnDJr82qit85p3L18GSSIfxp2mefe6xEUJD1urtpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nebius.com; dmarc=pass action=none header.from=nebius.com;
 dkim=pass header.d=nebius.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nebius.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K3+MrmJXv9xZ8zRsG0L2/+pjQ0iVDq/ioIEySgHwCQM=;
 b=YddIfEwTqkzkI/hZ+fpA3g5GJvGhhgMoiI8LNI4oH5tACnZ0cW+I+6FDKadBjNzv+McxRut6Aj9MyHIk6PXv17ZR0orZg1MiC8kqx38LOvgO+mFB0YvCqGHfZhNrrGJh/sHKhaKkN7tTt2XCFaqRtsDzRUFPskpahvgTtEIvRj83tGHDn2TdvQAsC+lTnx5CcHiToA3Fy/vK5i4HsKF9ouqf7HevXbZoZsbikM2roIdJ+ddVJP5oRAz4KFiAnBNUJEE6b00uYR4SE7eF8ZYQr/vmZhHXRcnHbH49KzrHwJRQnzQ8ZgamfDUfHb+y5GZ1Z30CuqmgZhDSwFLf4dULAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nebius.com;
Received: from FRZP190MB2168.EURP190.PROD.OUTLOOK.COM (2603:10a6:d10:136::11)
 by DU4P190MB2591.EURP190.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec 2026
 19:59:58 +0000
Received: from FRZP190MB2168.EURP190.PROD.OUTLOOK.COM
 ([fe80::5bc4:60c2:40fe:506f]) by FRZP190MB2168.EURP190.PROD.OUTLOOK.COM
 ([fe80::5bc4:60c2:40fe:506f%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 19:59:58 +0000
Message-ID: <427fc2b7-34d0-487e-b72c-d5182c6ac6c8@nebius.com>
Date: Tue, 15 Dec 2026 20:59:55 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] selftests: memcg: Fix test_memcontrol test failures
 with large page sizes
To: Waiman Long <longman@redhat.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@kernel.org>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 Sean Christopherson <seanjc@google.com>,
 James Houghton <jthoughton@google.com>,
 Sebastian Chlad <sebastianchlad@gmail.com>,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Li Wang <liwan@redhat.com>
References: <20260319173752.1472864-1-longman@redhat.com>
Content-Language: en-US
From: Anton Kuchin <antonkuchin@nebius.com>
In-Reply-To: <20260319173752.1472864-1-longman@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P190CA0052.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:656::24) To FRZP190MB2168.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:d10:136::11)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: FRZP190MB2168:EE_|DU4P190MB2591:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8dc8f705-20bd-4a5d-a594-63004dd423f0
request-id: 71a84d5d-66a2-4423-bec6-08df5ae5ff01
X-MS-Office365-Filtering-Correlation-Id: 71a84d5d-66a2-4423-bec6-08df5ae5ff01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|10070799003|23010399003|376014|366016|18002099003|921020|22082099003|10067099003|261022105027099003|261021123027099003|261022075727099003|261021135927099003|261021121427099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	FDrSDcmz9Nw6KbYdhOm4mgVBp2G0DereDHXJPAMQ3+qmbzvyf8SgO5Ro7dhlPZ/j60AdmQKrIlNSxSC8m5UxsH964Y5ORNfyr9d1rVM1qM3j4h+D1L7p18UHUlpmkK3dXmrdT/o20U+Z82UQ5mp1tGfJpqfEt1FQIFjjGQiilu0zrsb+4yFcuSdJqrzKktz9dr4QNIfXINR7lpCCPSPIAAFAidH7WW1JzLrhXEKAbp4OJwQl3uE1LUMwx7Td1w5A6zYocZj0hf+6RthNbuOBlEpM8keaiSFgS7mHefRIqUey3byoRko7up+/M97KhekttoBJUAPg2aI4+iHOkR0O1m3l00mxT34p3OBBn/TqhbvsFFVX5quTq/fnDDuDj7+izaXXICum0qNtkBg9Z7S+JPiK+g2FZpgjLLX6Wkcd7LSWd1Dp+i4frv9YOUgDWVEMnT2YviyIJOLFHlzBfECht/F8t8reY4wlfMpp9d6TdpfS3/hbo/EDGuJ+fA8OHRLZvupWgoXrGfAOWTc3nCh1x2LUQ5GYr3qxnmjFcM+WziZXXNdswZcPLcKnMySOeLSJreRV0sdB1JDsMT+1ZOuPWCB3g2qLrRGSGtlteJ9ryI5QAivjOX5s697g7ql7LizK2sEkkS6rUk4vCmG2a36Z+USTTV01HKezhu0OXBL9TU7cmqmc49jitfHr9nzDHxVOpkD3MH0VN5XdYMGwBJTcTw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(10070799003)(23010399003)(376014)(366016)(18002099003)(921020)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021135927099003)(261021121427099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?anNCMFhHZGZBbGhKNEFjd0c5VWk3RXp3Qm9GWHRRRzhaVnB1d3gyUE15NkF2?=
 =?utf-8?B?eTVrTDJCZTkzYzM5TStqTDF1Ync2bm9WdVNpMTcyLzVlVXlNNVpnZ1hoakdm?=
 =?utf-8?B?K0s3N2hYZ2czYWdod3VWZlJkU0k0aWJuVWt1ZkdhTUdYTlpzVkpCRmt2em12?=
 =?utf-8?B?S3F1amIrTTh1SmxIUnEyM3J1VlFWaFhoN0hjbmVmcUxJN2NUNHpuQmNvR3JG?=
 =?utf-8?B?RUc5M2dVQ2J5ZTN1UWNhdE5nNHU0SHA5c3k0NWZVLzhkNEMzcldMNXFJK3Jn?=
 =?utf-8?B?S2ptT1Z6QWNLcTQ2MjB5Ly9BMStUaHVrWDhtY21QK0xLTHBNZnExeis4eDNN?=
 =?utf-8?B?MzdUZVJFS0V0S00vdFhTQ3NMRUV3V1haYVFVUUJNT0xIenZLU3EzUG5LTnFO?=
 =?utf-8?B?SWxhUWZsR2RBdXlkSWROcXR3RGMzUmp0SC9oWkJwZ29kdWdFNzhtL1JRYlh2?=
 =?utf-8?B?NHFPTjVHaEtyZmVtSGJPaFNWWEg5VW11ZGNlZkJ1R3NsT24xdkZ3T1hSMnNV?=
 =?utf-8?B?WG5HTXkxcnpXK2IvZ0g2WkQxV1JreVNydjhNRG92ekQ3eHFGajhXK2ZGVVdO?=
 =?utf-8?B?UmN2TU1DRGNhODZ4d3dJcFh4Y3FlS0lPUmRQeUpaZmxTYkxvV1RCNXA0TjJS?=
 =?utf-8?B?bE93YnNSVmdVc3FrOG9vTG9kUTBaU2xlS2VSb3FiczQ2VmRaa2g3RHJPcU91?=
 =?utf-8?B?NXpVTkJZa2RQZS83bFoxRFFnSXNmWXZ4N1d4Vmo2SSsyRnVUcWhERFNSSU9t?=
 =?utf-8?B?R0Exb3llYXFsUG9rZ04vS0JHL0hDckdIajVMaEoxRXdzOGlLdDUyZXVrZmpX?=
 =?utf-8?B?REVYYmpPOERSeGM3aWNCcTY3YnY0VkRyVDNnSGwxaVBkamttck1aYmdUSkk5?=
 =?utf-8?B?b3p4S1ZhWGFTd0F5NzV2ZlZaUSsvZmlqcXhDem5sNFVnNG0rQ1Zmdk9BY2xq?=
 =?utf-8?B?TVRTeXdpdXlqV0pjZ3NEZ1dXNlJDbnh4UUM1TFR0UGtleHk3ZHJudTBLeFpH?=
 =?utf-8?B?dVAxa2FkYkpCTEtGdCtwbi9rbDZFOW5tU2M3K2dxSmltci9xZ0g2TjlpeTMy?=
 =?utf-8?B?RlhWYS9kZWh0N2ZVNmhIaFRZRVlUWkNhQlNRUG9PdXhkNk1Sb0tmU0ZMY3Zp?=
 =?utf-8?B?OEVkNHZVMEg1WVdtRTQwTjAxbmFYV1JJQlJDUDIrQWxDcGVxbHl4bHRud0Nh?=
 =?utf-8?B?dTdIemp5VldsbFh2aEFmUkI3ZTFYakhDMnlFaFU0RHV2SjRjbEVYL1pVdU1G?=
 =?utf-8?B?cG1FRmw0bjRoRlczV2plMnpkZnFKSmJVbEM5WG5qNjcxM01yNjAvci9FcXFp?=
 =?utf-8?B?MWx3WVNvMkRoQ2ZUWjF1bmNCaDZIa3g2WGxybk1BTExqQmtMMkJic001c0FO?=
 =?utf-8?B?ajdZZjdhajZBT05tSzB4VjYveURrcThoODlsa3FISHVPNVRqeXNhMlVBekhK?=
 =?utf-8?B?MXVQZ3JCcXpnTFgzRlFqQXVQTGdtTnh4WDErcWgrbC8yZXZncHhRVFk5VUZL?=
 =?utf-8?B?YlB5endRZmhnMDJqVk5Xem5EOXZjOW9zclNqT29HRFpLTytQS1F6L2tBY1R3?=
 =?utf-8?B?MHh3MUhxb3M5MWIrT3A3U1FKRUN4VHFHYitCNFhsVDdYRDRDMjN2c29SMzZr?=
 =?utf-8?B?RHNsQlpMdUVmKzk2cnJZQmNLZ09IQ1lITkhtTGhkaHo4T0JGa3c3My9IbEtS?=
 =?utf-8?B?aTNWMVN1dFp4bzNXVWlhc3hVNGE1cmk4bXM1ZzJKRENFOXo5bnU5OTZzLzlR?=
 =?utf-8?B?cDlWNDJQYWdyRTVuQ3JHZWpQNFZQQUdPUVJwYTVsWU1XTHVMaXhVVnZTQk9v?=
 =?utf-8?B?YzdiOUZQN3FIOUtZUVNKY0RvVEwwR2Q0OUpTekxVL2JGdnVJb2RXMjNrbjB4?=
 =?utf-8?B?UDVVNmRab2Q4ZWV1SmlwcXJlMU80TnBJczZ3bUZITWNrT21uTTZRekVZWnZR?=
 =?utf-8?B?QWlyOHdnb1YvVjVqSUpSNFhwckx0ZHF0MWZuWGJQbkxkU3gvQklpNWl3WHFW?=
 =?utf-8?B?L3N5eDN6Tk5CUUpGNWtmRnVWZWI4NzNlWW9nYW9obUJleTdiNElYMHN3VXZJ?=
 =?utf-8?B?WFZiTWhnczJjR1N3VlhObWNWbE9lSXg2eTRvV2tlSkpEak0yYzdyeXE2R0ps?=
 =?utf-8?B?RWtoOW9hdFpxekhwQk50bjQ1NFlRanpPZzBuYk1tbE1nOWJlYS9wMWhoNW5X?=
 =?utf-8?B?UE82YVJZSHBVVFNzNDhXbDNXR201Q3lxYWVUcjhUYkpiZDkycXBQc3Q3dlpC?=
 =?utf-8?B?VXRSVXU4dXVKdmwwUUc0VXFmalRmWHM3S2I4ZGt1TUdaRkFnK2ptczdZcGJu?=
 =?utf-8?B?KzJCcUhnWWIrRmduUTk0WkRUVFNvbUthZ1NLamtvUlBkRDFkcVBJemtFdlJh?=
 =?utf-8?Q?uvPDP5jijiqE6plgbiXTvYqfj/jTJUZiZu1JvdOXB0Xsv?=
X-MS-Exchange-AntiSpam-MessageData-1: 2rknJQv0gGcAGg==
X-OriginatorOrg: nebius.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71a84d5d-66a2-4423-bec6-08df5ae5ff01
X-MS-Exchange-CrossTenant-AuthSource: FRZP190MB2168.EURP190.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:59:58.3668
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4eb23c52-f3a5-49bc-b555-0b061267a984
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GNTQBDjnZIxNA8eO8GakKiYNEcoP6pCBkDKjy+9gTjRuDxArJdA2orlDMSJ+nJt1EFK+/I8/ea98lk9DqvIiTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4P190MB2591

On 19/03/2026 18:37, Waiman Long wrote:
> There are a number of test failures with the running of the
> test_memcontrol selftest on a 128-core arm64 system on kernels with
> 4k/16k/64k page sizes. This patch series makes some minor changes to
> the kernel and the test_memcontrol selftest to address these failures.
> 
> The first kernel patch scales the memcg vmstats flush threshold
> logarithmetically instead of linearly with the total number of CPUs. The
> second kernel patch scale down MEMCG_CHARGE_BATCH with increases in page
> size. These 2 patches help to reduce the discrepancies between the
> reported usage data with the real ones.
>

Hi! I'm wondering if these patches are no longer required and the 
problem has been solved in a different way.

Looks like I've encountered similar problem just not in tests but while 
running small k8s containers on large hosts with 64k kernel - they OOM 
sometimes during start.

Tracing memory consumption shows that it grows in big increments and 
sometimes crosses the threshold. Obviously I can just increase the 
limit, but with these patches counter changes more smoothly and more 
precisely represents the amount of used memory. That's why I think if 
would be nice to have them in mainline.

I don't see big objections in the thread so I'd like to ask if v2 is 
still planned. If not I can try to apply suggestions, test and respin if 
that's OK.

> 
> The next 5 test_memcontrol selftest patches adjust the testing code to
> greatly reduce the chance that it will report failure, though some
> occasional failures is still possible.
> 
> To verify the changes, the test_memcontrol selftest was run 100
> times each on a 128-core arm64 system on kernels with 4k/16k/64k
> page sizes.  No failure was observed other than some failures of the
> test_memcg_reclaim test when running on a 16k page size kernel. The
> reclaim_until() call failed because of the unexpected over-reclaim of
> memory. This will need a further look but it happens with the 16k page
> size kernel only and I don't have a production ready kernel config file
> to use in buildinig this 16k page size kernel. The new test_memcontrol
> selftest and kernel were also run on a 96-core x86 system to make sure
> there was no regression.
> 
> Waiman Long (7):
>    memcg: Scale up vmstats flush threshold with log2(nums_possible_cpus)
>    memcg: Scale down MEMCG_CHARGE_BATCH with increase in PAGE_SIZE
>    selftests: memcg: Iterate pages based on the actual page size
>    selftests: memcg: Increase error tolerance in accordance with page
>      size
>    selftests: memcg: Reduce the expected swap.peak with larger page size
>    selftests: memcg: Don't call reclaim_until() if already in target
>    selftests: memcg: Treat failure for zeroing sock in test_memcg_sock as
>      XFAIL
> 
>   include/linux/memcontrol.h                    |  8 +-
>   mm/memcontrol.c                               | 17 ++--
>   .../cgroup/lib/include/cgroup_util.h          |  1 +
>   .../selftests/cgroup/test_memcontrol.c        | 83 +++++++++++++++----
>   4 files changed, 87 insertions(+), 22 deletions(-)
> 

