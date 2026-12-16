Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429010;
	b=Cjum5uM2S0P1BirN9Nxg8LZRyExj0kFGwgltwwKkounkeIyZ+xPYUFlAVcEMQ5OUgj6i
	 CeH5P+T+5oDZHv9U/OUINqbJzM73vQmEPLSON9io2aVB2uuLHrQaeCM1LpoKWDqLIv0t8
	 IRnjuAXLFYqaITDB8N5lqBpg0KbND9B5VOkOXBUGQmve1oIzuJ7touaZJohrdpZyjE1F0
	 BxfiCHL6aBjrB+2tddN8KA80B1mLxmJdM6GhW19frnStt47KnGC9W3gApXJ0QrkdxIioC
	 U14sMlUp4C2fNIiMbKSYtxtbNjsNPJ1fXx6eRZjp8cbETAnklQcOg9N5Kg3WhO8GgtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429010;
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
	bh=TPYgFCbdTXEHzI+jpXbPa73bD2jIq2BwRf7bX9nOzGM=;
	b=XN0Sid7TvDdHb7exQsuQm77Ge15G/tDlX1AIBKlkik4frC1DTCT+nXvHc2IzK/IyAfwZ
	 GP01hIW2VPYUrNaz2jNf1DFqhCmygGD8bAyK7yDIVu6fL02yYWNgByU2WxOsYBgC2f+Of
	 4S0A6w90Qdwa98ax7d9m6Izg+g2gTRvVJiFJo9otX7Qbchtz7NAnU8ndKWr0ryR7ss/7D
	 7pKx5G0Lu/6K+Wbmia/tHKB0Um3DjTMV/NemQYIKchOtgDUjKuXPQwIGKjq7xnizxOdaQ
	 PdMB7RxtCT8qJdabhuRtZ1J1mIjMELMxgXbOptu9OWSrqvM4c4DnxbXo/rOZuc0vcEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=hjXNI9nz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.72
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020072.outbound.protection.outlook.com [52.101.191.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9EF606A320;
	Wed, 16 Dec 2026 13:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A9EF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=hjXNI9nz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nLm3b1Wv5P4LPlZTD/cAQGa3YRUF8YpylgR75n2QxL/esPfNrFxPQ31jicxA/ANFa+1OHKjU3lxQk80eiig91tCNLYbCh/GuWLUX8SY4+LHcL2qMXhVsfwBsluqH400wQ035FFChhWjDTfi3rRn9nhR7aZE1yT0deCG2iChbCXCRHdoF0058LRNcaLXuUaC52kRnsThACl+cBj3ScX6K6nTfMxjqN7q2uZkNHzcQc0JJ1E3eEhCLkshgcyS0VFtoDusaLRtGFpH1D6enNJCXu/plr8sS4ApdfDXhqOFHGnax2GMkFH+e1+RCo6g2wx8RBadSXK/4/mY1YXbCNfqRkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TPYgFCbdTXEHzI+jpXbPa73bD2jIq2BwRf7bX9nOzGM=;
 b=OMDQAYkWHrn4m/arUkYu6Qb/NW6Otth6e/xYnzOLut1aH17uKZqdopGncpW0hUFIChuqlM4AoNcEngwmuNha8M4cGixGDxbDBJGRC6BPScbe+yrIWoWPc8M+aOFhtKTIxv4sxASJFbdxc++7J+j5mEonPWMEnzWNx5GchrLb1bhTe0qPN8G3tOZwPFnQSbWuKYdPFXDei3OvhOkhSkl6vEM8ronFTzHpWgtb4FvSAyKAsrBeYQVlF+uTTlNCm0VdrujJNmBv488gjj+Zl0B8a4g4aHpGMzSXubViNh/aFh0m8WnPWIQYTquJUG3FpeRNs0z0om2HC79o1/QOzzQBIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TPYgFCbdTXEHzI+jpXbPa73bD2jIq2BwRf7bX9nOzGM=;
 b=hjXNI9nzStoPXBAIj8rx3sEExbVEDLghTToeZuAwmr68oUJCc6z5a1ut1xGqeO9HF2CuOGXzwpVHbO7ppHDGD0rKnCQf8yOkxOUt/AhLQ+ryU32c4twcW4bbBnphSyVjns4jKRla4LSgjzlefyxro3YlYeXjSmVpJuQ1kLFBHRPY7QJ4EZmKbn4sTHpyenjoXaG3BkmvmVxzKfa4gHyVwgd5W5v6BqyQXUU//xd+s5JJujKV4DGx5ck9OyqEd2o8cp9SHAH2TTFgxk1QfIf9ZLWukw80Fo7VWeOQhQbdSS/DNpc1fJxMIDqxBzncA4D/7snJqfKPVCtRnkQPBguKlQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQ1PR01MB884671.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c00:106::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 13:50:08 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 13:50:08 +0000
Message-ID: <e5915fca-95ea-48ab-af3f-f9cc049da206@efficios.com>
Date: Wed, 16 Dec 2026 08:50:07 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 08/58] sched/deadline: Leave an active task alone in
 the inactive timer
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
 <bd04d1f3cd84ae3cf40d49944e1edfbdeac1eb87.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayJ0Zr04tSOTpa4J@jlelli-thinkpadt14gen4.remote.csb>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <ayJ0Zr04tSOTpa4J@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0203.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ad::28) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQ1PR01MB884671:EE_
X-MS-Office365-Filtering-Correlation-Id: 689b8c30-6196-4333-4480-08df5b7b7f47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	PCn38tbqPfBzYQ0f4lyKCd5YBmfcsSJVda9ck05+WfJuV+WFu7XHyYRAXFaZBxrRiHokvKpEfo5XEqRrhXNI/rr5pO0tTNWvu+eGRNNfMOKUPkQ5NjmCuVMh3Vh6xDJx69FpGsnsUAb71kKhbEtGF/O2VePGza/JDd+tBz2Csk6Gvd/tnDB4iVlXaXDB5G/yZn0Ji+4WS2BAKs/cFxxUK8RyV0Ufl362SCDwKc8Ts/rV3FINjDWbTBCExj9rgQo7+jzgkBaTU4XZjmfrISXxO1nt7JjFBDREum5iF20hIo9ws6c6WmnAgJ49aeIXaNcZrViL0Hl4JdMV4HPwtiMoIOwzrXCIQRTY7qKFBWAfqmxxOdkRnATRp1HI8oddSLxc5+968/b/5k3u74/ISyY2x3wJo407bNWoctP1ShIVNs/1Ajue5BhVZZgTo1vCqwPaChDhB/bmKVCaoTh7eqqfDPs811mJHz7YLQyU64w2rKOTzByzfTNdMSHu676pscq/NGdjCkE88tStM8zwltcnyV7Zmr5TbU4IKnnESpLoNatA6WBRDLxhZK3CdL+d/Fyjw/XxZRTDDcW1KoCbjw0/1QkKMdYd1LShPPOJe2oN4Qg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U1ErMzBnNUU0cElXY1JES1VRYVhiSXJ6RG0veW9GNnRseXZ3dStUY2dOcm9O?=
 =?utf-8?B?cStCeklWNWtZd0xLWDV6aGJsR2ZweVhvbUs2KzBHUmZteFFaSSsydkVqVmJo?=
 =?utf-8?B?dm5MVmhoUFhZOEoyeWNEbExYV2IyajFyWENRNFc3Q3hjUGt6LzRIL1dXWTd4?=
 =?utf-8?B?cTdIZ2x4NDNYc1p0bGZhZUdTMitpUm5NeHVaNVRKbEhGbDZFQUt2MlBFZzd5?=
 =?utf-8?B?d1VDNjF2S2daRTBGdEw4ZlNERER6bXZtbEJpNWtERzY5MWFJV3JXWTZiRHlD?=
 =?utf-8?B?dXBTZzdOaFJiT200M2YvdHlQQ1pZNlFWWTZjOGxCZS9DR3hoc0I4MmRmMkFv?=
 =?utf-8?B?T0lpcW9oUXlvYk9qQ1YyWnEyN0E1WEpLeklCYjlXN3FMSzExNUZIclRBclJC?=
 =?utf-8?B?TWlvRUN3b0FqWXRMeUVTMnNOOGNsUGpXd3BWakJJdzJwYkFsdDRQVENwWEdr?=
 =?utf-8?B?UHVCcnFKMDBkdXl0ZE5adVhVZWVlVXlNSWprcklNZHZHVWtyZjBISXVQU3Qx?=
 =?utf-8?B?U0FMWTdmN0xxcFhHZDB5NHVEWkV6aUdaKzU2YmhPc3BrUWRaUWV3S0xqdXdu?=
 =?utf-8?B?ZGxrSis4bkF4NmFCeDdTRjcyZks3RHFtWVIrL0hvZXcxUU12dDRZUm5saG5P?=
 =?utf-8?B?cHlkN2dZT2libjFmUHBRVmNVQUw0TFpEMW1SK1ZLekxwSVVvK09RRExsRFU1?=
 =?utf-8?B?VVRnOWQ4R3RtbVBYMHMyRTlUUTdqZmFtaFZodE5sT0JIRThLdE9jTENQMG5q?=
 =?utf-8?B?TG1jQnVqd0VUWDdOZ3E0SkhuQnBTZEJIQnNzKzliUTREV1MzVCs0MFhCRmVs?=
 =?utf-8?B?cUdMUzJvSDVaZWdIWEpYMHhKRmhza3UvRUVDaG5hSU9xRkNSSGRtenhhVCs5?=
 =?utf-8?B?Tlg2Qlg1UGdPYzg0NEt1SjF0ZE9yQVBPdTBnbHBYVWUzdmxiVnBBUCtwbEFn?=
 =?utf-8?B?VjJzYlVMTml4Z3Fmc1pORnRLQVhKRkw3UVg1UTF5Z1ppMTFyTkFlbE9nc3FP?=
 =?utf-8?B?U0k0VDFoVkUyNng1YnRzN0JiV2dmMEpoN214VkNBcm1HQzhnVVRBT1AvNU05?=
 =?utf-8?B?cEwrcmErTmFUSHRiMm5YUFdUc1ZsN1Y0ZG9CK2UzSVd4WkJieXNIV1I3QzNp?=
 =?utf-8?B?SVRlL3ZidmYxR3JnTTIrSHBFNERYV3ZvZTdSUEU1R1BXUXN3dE9iMWZpR0JS?=
 =?utf-8?B?aWdrditsU3JibTFGZVNUK1hKTnF5aFdob1RBcVJ1b0ZQbHY0cmZndGhkWlhZ?=
 =?utf-8?B?UExCSXVFZ1JCTWdaMzVUbHdnbEU1ZjJtYm5QM3Exam9BaXl5ODJpMHQxV0J4?=
 =?utf-8?B?dlF1N0tjKzNVZHdocFV6dFNQd0t5SGowTGI4M05mTzBsZitXR1UrV25CUk80?=
 =?utf-8?B?dXpmdkt5TmxrRWg0N1FscmMwdVVQUVNWWVNkZFlqZCt1V0VOSzBiQ1dDTVkx?=
 =?utf-8?B?SElZZm5yZWFiamVPc05YcGFCaHpXYTd3Q0txVW5yYWM1UVpMKzQ5SGR0UCtp?=
 =?utf-8?B?bWhES2dob09aNk9oWHRUbnM5MWVldG5vOG5SVlA4eW1yNWREZ09EUzZiWnov?=
 =?utf-8?B?Z2JuQzVFU2oxMy9kQ2NDTEFXQkhleWo4RXd0ejJoaUFJakRTMEY0bGdlMjI4?=
 =?utf-8?B?bHZpRjZVVzNiL3ZtWXlTRGpTTzNSb0NVL2JueUE5T2pTaTFJNG8yWFozVlJn?=
 =?utf-8?B?NHN6RmhDcVpnTC96Rm5ZcXVEYUpndXk4Y2xoRTQzSTY2SXNqcUUrajBzOTFX?=
 =?utf-8?B?QU5hN0N2a1hidWQwODUvTm9HRUx4aklaTjFhamkvOXhmN0xmM2FhYXpQRGlP?=
 =?utf-8?B?VGRWcVBmQ2x4TFlmY2QzaEw2YU1LYmtqRWNYR1BpUzRpb1VZSlVsSFVMRTBJ?=
 =?utf-8?B?MkFtTnoxNThHblM5Y2FxVnAyeFdKb2d1RndrVHJaKzlnSEsvV0piZE1tcHJH?=
 =?utf-8?B?K2IzVTYrZ29JRmppNXZ2ckQ3aDhwM1BSUjJWU3c3Tm1VeGtrZUlwcTh4SXRq?=
 =?utf-8?B?WjBGaGJ0Wlk4SWl6eldheGpxR2gxeXowZmJpd2hiWHdjVXFNZW5MR1dsS3ov?=
 =?utf-8?B?cDJxRHhBbm1PVFlmQWptL05ZRGFyUDJXZFBHSTB5T3Z2bmNKMXpORkVFcTQ5?=
 =?utf-8?B?b3pVMndscVd1OEFSbDNVNHBwM2ZGbDc4akUyUS9ZWTNWNnp3MzZSTjZmcTR4?=
 =?utf-8?B?VXQwSHNzR21nMVNmTGtZNlNTOExwbktmL1l5enJOVWNKVHdqM1ZuREY5TXJW?=
 =?utf-8?B?bjJxdWgybzA0enBKbFFSN2tGRFB4Nk5tL0RhalVIWGhXeXlLZStSWS9uSEl5?=
 =?utf-8?B?SVJ2VEJXc045K2JDTEJIVmxLbndKbWNPVFNHb0RCRnQvSXYySXJRZkY5Vmpq?=
 =?utf-8?Q?0oSiOBeAcL7Lhhfw=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 689b8c30-6196-4333-4480-08df5b7b7f47
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:50:08.5359
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 82VqEsGhx4AlG2gn+Es7yg8QuhJmHcz4y+hi1NQztjQGimpiyWR55/1wHcX64FTlW++Von2ARW7sDcl570TZMx4wYFweJuVsRQQO18tWkVg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQ1PR01MB884671

Hi Juri,

> Minor nit, probably not worth acting on: after this, a task only gets
> to no_task with dl_non_contending set, so the check there is only
> needed for the server. Fine to leave it as is.

Right. The next version leaves the check in place, since the server
still needs it.

> Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks! In the next version, only the comment above the new check
changes. It names the condition first, then what cleared the flag. It
also adds a case: a change of parameters clears the flag too, in
dl_rq_change_utilization():

  /*
   * Leave a deadline task alone once dl_non_contending is clear, even
   * if it is dying. Its last dequeue needs its parameters to remove
   * its bandwidth. While this handler waited for the rq lock, a wakeup
   * or a change of parameters cleared the flag, or the task came back
   * into the class, which it left with the flag clear.
   */

The code and the message stay as in v16. I will keep your tag, unless
you object.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
