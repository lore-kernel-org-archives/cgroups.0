Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.94
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052388;
	b=FYR7CDdt7TdIaUcuk52TboPr2MV5f+tnmD8E0HOT0+dvs5Dxszf9xmKE+Jhncxmv32Uv
	 TG18zpeCZJBoaOYOtvp70URPZbW2s+kNCCzqzOafKe6E8ELTyP+MkUtHCHCVVIeJSmAN8
	 t+/d2eT18OvVRPehwBqRDRp5Gs5UfDpjiqSJ2NomevhFU3a7SFqFqL0/M+4mucvYczjd6
	 C89JRG+GFTMF1PepJXnMMmGZVOaKKk6fuTHr2Q0rrE2u0Q4gi1F0REDbIJm2IFSOMAPQu
	 2aJnai4yTTZEDTJDrXASv324WopPMdcn4WCq3Js5N3wpolw5J6OKG+67viG+nRaVYiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052388;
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
	bh=OoMoHOmyUX8OxuKr6fJ12D4TygXIf52QZEZYCy5ZX0c=;
	b=hbJG9UMJfqwcdRbFQPCt1zgrzkPi7lyR0qI8lMeUBwyA/KKlpjbmn3BHBDi1+MrL9L4l
	 Iaruf95Zo0WL/hqJQFKUu0B5IHpB7c7uDljo5i/qjXIYnrrFZgJYDGqQO4hFvolxhXuti
	 J7huxouVSSAp+eGQ7VyeQ/ZQa5XgXOadcDjt1C1EnE92AoFehHQgAiBVWATxCN3j0pQRb
	 f2Rm4WIBs7eh4nELCYUG2m68aNYhO1eXEbRSYWeoaxzMy3oD5xYiN4KW/8f+xDgP2ez5f
	 IeT2MeEU+WMjz8WkZuI8T8kjPC5WqiYBuUpe10qqhqTs3KdPJPl5KPNpi7oYPHdZaCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=XeyvcbeQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.94
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020094.outbound.protection.outlook.com [52.101.191.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE2B606A31C;
	Mon, 30 Nov 2026 15:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE2B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=XeyvcbeQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mi8P25dg7/xnZnnCcOZGXRaduGBIYAg6XSywOKigNVjteTwe9MfqeRBrYYghvpOJohMvkGGR06PE77O6MAN2P158tnMDSdr7BLuRsxP6xW0fzbg3qDLPEFqbENM2ieR0IBDRRCcu55xGCgJZjkVoyjWL1YT2RxQ2gOujIZ6SYKDsUuJjTE1Pk9aKtmdfiV6GFen1XAFIpTsfj3kCl7zup9xQ+r/VYi+vh34uZ3z1EMnHhiXz4ZmbPg1kxqhiezNSXc0BlQ5S4SxWjDKPwuUokofLos00cH1YkTpQLY1u3dfjqgumsdcCDNznkAQzkxEJF94N3x3p8hYmbyd/Kshw4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OoMoHOmyUX8OxuKr6fJ12D4TygXIf52QZEZYCy5ZX0c=;
 b=vS1wyy/FNvhmGxuCBOcVheGpPYYPySnlI3rxwAV1pq0QypWUZUQzgRTaK4xDCz/4L23NcpgJcpimObxF1wvfuEFCsoWgM/xQuJb0kaKR0MRCnmxC/SA17wIxT6NkDfvxZ1SHHk3ChIgqsdk6C3KqAzufaS+XNXbwMAJ01PMHConli8JF+/uNL10TfHRnrSWcaNIE0rzRWL91BM2EkQyK4U3WU7UhfY5W8g9wzpr8NfX6TgPPHdksEtfXyLY+BfeQHeMrNT/6YZcZ5T3qTqvfK1cHHgGQSfkrkvuTQl9qICj2RQrlNc6ual39nLuSJOQOMR6qvhPDFk+3UuX7zzTIEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OoMoHOmyUX8OxuKr6fJ12D4TygXIf52QZEZYCy5ZX0c=;
 b=XeyvcbeQlSCCNswDA6AkMMuSenPIsttv4D+XEdtVGH6EjfnZCMbQtLwwO5XJX+6o4yWeLpu1Ns4PYQxTpZS4KxfR4OoFiSIKhfOlb1DNW1hj/jwVKiWKG8wXsj6DWVQ90MkQuaDQizHXJjbhwb45srSQKQe3ohFYpdpqM+cE5utiaolJFrcm6N/wN7LLJK5X/wcmGaarF3AOg6nLJb/yIgE1Pzr/lKd7wLaKhVY6YAUgb9Luxp4UsIo/e3jPZ0L1azmIGgj42zxPvrISnr0E0+eXxFdjT2wQpukvYKJ+b9IIKLZpRYha0qWLj0y3jdqQnMmm0ojiPo2jYcDtqSPPoA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT4PR01MB9734.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:e8::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 15:26:21 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 15:26:20 +0000
Message-ID: <777f6ac1-d7e2-43cf-b9c0-19cd5bebf8a6@efficios.com>
Date: Mon, 30 Nov 2026 10:26:19 -0500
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
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261130141225.1e78e5f2@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT3PR01CA0074.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:84::32) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT4PR01MB9734:EE_
X-MS-Office365-Filtering-Correlation-Id: 6efe673a-9acc-4f42-e2d1-08df4ef64928
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	8bCiJZs522WzGx13TD6NDvVhGo/56B8Iquf0ef47RTsohDSYOiFqGWrSJeL7fpw6Qt43W6Ouzc30adJEHkExHAZ2kkwXbidabCshkIWYuLd+BuNzkP7joDvEyNmnAuGMoq+udQ6+rEJ+nqgwrXyFc0DA4ZFMRd6oydqALzIZ9j97Cz+TIhnBctfDD8Q/H7MlC/5riEuaZ+8HzMM8JduluOR0GAjyFYkzAu9sXNhQhOHxlxA8uHW3m8AIHsPSdnxabxjqRtdHHfagTGVE8m0p5UX9k4Pisq8A7ygW1t5/TXl2+WF55MG2NiaZQxCFKWgVt1uuCPe5RxrjCiILmufQ6N1/emx+k5swv7Ci1vN9zruAPcMnCYTnMOrfkoZ/X8g3aKyQRM5dXjzE2PvHBToWkQmU8z6i+PTcpaCLAR7580Q6hCQZYNk+a5XZdU+R+lPh6a1AxUz607CkcuB/1YLFnIO0RN75ZrNTwUYc8mumSrZoaKcnahKPbgSjwbOSLchE7MaspLci3Vy4ELl7wzkAnvSVw0EhWDflQ6miCLKq3B1Koih8pnbzb40BdVNeGNcKho1vZKhzhcPslspqsNzMy6aftSb/xM78WfJ54y9rZIc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b0prbmNDTk14eTBaOFhPSGhOSE9tZUFDNFJjTSt4SzRvUzUvYXNnSFR3QnpI?=
 =?utf-8?B?UWNINlNKNGlBMDN4U3orMEQzWHQwSCtIblVDQnVCSXFSR29IU2FzaS9wWGhi?=
 =?utf-8?B?TlJOWlJhTnEvTWxRQkN4T0FhdXJEMHpnaWh3NnpaUWRhT3JlVlhRTDFvbmFW?=
 =?utf-8?B?M2RiRk1pdnFKNGpDVFRMRW5KUFYrQmZMc0x4eXkvSHdsY0t5cGJLL1ByVEhS?=
 =?utf-8?B?SjdkcHdlVVJFM05MM0U5ckhVZ1U1UExNT0ptMzNXVlNUTTIzdEtyVnpFc2xH?=
 =?utf-8?B?VFNOVWlPcHVQUUlPSmdta1hZNnkzTUdNMndoL0lod21kd0dFTU5peDMrdlpN?=
 =?utf-8?B?ZGNvRThPWTEyQ1VPVE1uejBSekFoVDdMaDNoZ0t4czdtNnJGei9OaWV3YkMx?=
 =?utf-8?B?NS9yNFBqS2lvYmlKT3IwSFIrQWllM0tmYnpiTUZlcXZteWo4b3dzNWRodzZo?=
 =?utf-8?B?MXUxUFBjVDM3WE11dlNYcnNjUXcrL21zeVVVQUNPN0RSUU1ISWx6MXk0a0tw?=
 =?utf-8?B?ZUlGOFI5S2NxeW1JTmF4NnBQeFVyWHlXOFMyemFtN1hkQVNQUmRMT2x5ekp1?=
 =?utf-8?B?SzdvZTE0RXhRWDJidFBMdkkwNnV4cWszekVESEhTNno5RzVkNnZqT0FhcFNW?=
 =?utf-8?B?QU51ZGJhWUYyNnJ6STYxd2oyUjdCMzFOa0xIVjUwT25oNS9ZakdZYzBQb3R3?=
 =?utf-8?B?NGdKSlFPVjlvblhkQ0YwQ2lOYyt3dEpmVDY5ZXJLSTZGelZ2eXY4blMrWU5r?=
 =?utf-8?B?S3p0VndaYmFWUlRVQTNsRjVBUGFDaWFxT1Jyd2xVaHJNTFpxMVFETFZvMjk4?=
 =?utf-8?B?d1lTMytMem1UcE5UWVBuMGI2Ni9GYnZETGRicTJISDA2V214aXV4L1RoeXMr?=
 =?utf-8?B?bGo0SlFRWDJ1dzNKbGRIa1l1QzIxYUZsdUlaK3UrVENWcyt6ZXRCM1cwSG00?=
 =?utf-8?B?MncvRU1pNWVsbzNOeFVuN1R0Ymc0YjJvSkVybFFhUjk4UHNKTFEra2g2eEFG?=
 =?utf-8?B?cEsvZXlicmlhVmNScTdob2lrVTh0NkZ3OUo5dE5zQU5SaVlnK2l0Q29yT0x5?=
 =?utf-8?B?MjJIN2NQc0NvKzk0MGJXcVhBRlUrd3UzUGJXRDQ4alJ6aDc2YTdTRzJFOVcr?=
 =?utf-8?B?T0tzNmYyQWlDQXoxQ24vR2dqMENXQWVCTmxuN0dmcDhmVC9qS09pQ0R3WjBW?=
 =?utf-8?B?c09QYXU4UE53NVFXT3pvUjNPMmxPL3Izakt1TmJ2eHIyeExlaGFMVzQ2WTJj?=
 =?utf-8?B?R090cW4waFlrTjJ0T3VxdWRBUGs1blBLU3FJYVdweFJMWTZJRGM5NWxjZmJj?=
 =?utf-8?B?M0dGNzZJMUFWZG1SbW1sa2N2bVNzbTNLVjJjdW9PR09FSUdpaWhEVmsreTk2?=
 =?utf-8?B?M21ROFRPTE5pT3FJZDdYTFMxcmd1aDI0ZytJZjFrek4rQXR6ZHpqbzA0Sks2?=
 =?utf-8?B?NG5zM0k4eE1yblZxVDJQQk9hcDdBaVdVbWdDNEF0andsSjNINzB4Z01FcFNY?=
 =?utf-8?B?Z3Q5aDhKSERZVkx6NnFYYXVuMm4zYXlnRFozdWZ5M3Ura2k5c3BlZWwvaWpu?=
 =?utf-8?B?SitwK0ppK3E0anIzZTJGVDBQdVBQVTR1ZXdCcWhrRW1DV0Y1aDlCT2o3T01x?=
 =?utf-8?B?UVVsVHFSdSsyWGlSUkxEaW9RZ01sSTBMcktRZFpYVFljQ3Q5Zk5lb0d6a28z?=
 =?utf-8?B?ekgyUGgxV3NUc3N4T3FsUXR5U1kvOWtwaVNPYXowNXZQRG5DbTFpZ3hNU1Mv?=
 =?utf-8?B?NklqVkxEakVIWGF4cnoweVVtRVBBN1Rvc1NnWWpQR29rVThvMEpDSis1anA0?=
 =?utf-8?B?Tk9wL0Q0NkRuZHRDem5pb1duVndFZEpBRHVjd1lPanhTTnVORzZwUmgwTlI0?=
 =?utf-8?B?TXdLY0hNWm5HR29pcExPRlh4UDRKWWpWQlVrWFhSL1lSek1DVEkybGVXbkxG?=
 =?utf-8?B?NVArMjFFZGZWRXhwZzhzYU0wczdmQXp0akx4dFhZVTZHcVhMR0M4WGt6OG4x?=
 =?utf-8?B?WTZ5UUtOS1dqaUoxYlpQRnZsMGZVWE1RaU15c1VhTkt2SStZcVFYS0pJb1pR?=
 =?utf-8?B?dHBRdXFJSnZTbE5LYUtHbFhqUng0eTJ2ckpYTzNDTkZ5Zm51cFlBT3lsRTdM?=
 =?utf-8?B?QXAxU2dQb2RwQzd3dXZYcm9xaDlhNk5UZUlIaHFpNWk3TGUxd3lIZFp0S2d4?=
 =?utf-8?B?V3dCeXBaT0RRazNzMDNDdXZmYjQzbkF3M1l2NjhKWEpTN1dlaHBvQnZtL2Yv?=
 =?utf-8?B?MzhEL0Vxb2pRbWRBeTIrR29uYUUxUTFwWTJ3UDduYmhBMGE1UDZBcVZpNFdy?=
 =?utf-8?B?TFNMRjRLSWQ2ZVIvZS9ITGFtQitHaVBsc2VBekJoRXdjT0h6VEJkT25vd202?=
 =?utf-8?Q?YUxtTEwJ4CTrQpxg=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6efe673a-9acc-4f42-e2d1-08df4ef64928
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:26:20.8000
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pbLhVJ50jQMfpkwprzi0YR8PiVVUcBxjs3EwMuOyRXvSPvfi5ViZJfA1rX+CEff707YhDIVQFDQdVEmEWeBKnzmCiLYp6lctazoAc/7Icu4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT4PR01MB9734

On 2026-11-30 09:12, David Laight wrote:
> It looks like the casts were added to avoid an expensive 64bit divide.
> So I'm not at all sure it is sensible to remove them.

The divide runs rarely, so I do not think its cost matters here.
__dl_add() and __dl_sub() run only when deadline bandwidth is
admitted, released, or moved to another root domain:
- sched_setattr() and sched_setaffinity();
- a cpuset attach, CPU hotplug and a rebuild of the root domains;
- a write to the parameters of a deadline server in debugfs;
- the load or the unload of a sched_ext scheduler;
- a task that leaves the deadline class or exits;
- a task that wakes up or migrates into a root domain that does not
  count its bandwidth. Patch 14 of this series adds this case.

Each caller first counts the active CPUs of the root domain, with
dl_bw_cpus(). __dl_update() then writes the extra_bw of each of them.
Next to these two loops, one divide costs little. div_u64() is one
divide instruction on 64-bit, and one or two divl on 32-bit x86.

> Changing to (u32) is enough to stop the sign being flipped and requires
> 4096 CPU before there is any overflow.

Two problems with (u32):
- In __dl_add(), -((u32)tsk_bw / cpus) is an unsigned int. The s64
  argument of __dl_update() then gets a large positive value. So
  extra_bw would grow instead of shrinking.
- x86 with MAXSMP allows 8192 CPUs. A sum of bandwidths can then still
  pass U32_MAX.

> If this code runs every time a deadline process suspends it could
> get very expensive even without the divide.

No. A deadline task that blocks or wakes up changes only running_bw
and this_bw of its runqueue. At a wakeup, only the last case of the
list above calls __dl_sub() and __dl_add(). It does so once, when the
task changes root domain.

> The code seems to have loops across all the cpu - so I'm not sure how
> well it actually scales for large systems.

Those loops are already in v7.4-rc2, and this patch does not change
them. They run only on the paths listed above.

> I'm also not sure of the locking for the 'rq->dl_extra_bw += bw' in
> __dl_update().

Good point. __dl_update() writes extra_bw under the dl_bw lock of the
root domain. grub_reclaim() reads it under the lock of its own
runqueue only, and reads it twice. A write between the two reads could
make u_act wrap around. A 32-bit kernel could also read a torn value.
init_dl_rq_bw_ratio() also writes extra_bw without the dl_bw lock, from
the handler of the sched_rt_runtime_us and sched_rt_period_us sysctls.
It sets extra_bw back to max_bw, which forgets the bandwidth already
admitted. All of this is already in v7.4-rc2. I have only checked it by
reading. I would rather fix it in a separate patch.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
