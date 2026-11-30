Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.105
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052458;
	b=OF3Soh8yGVJkGsLCHEtPxCZIzF5zHKngLwKEky8NCAinjUFZW0xYqEYP2sayQYOjKewo
	 OUCSs2x2kfVEfxdk5ikpnalRdFrr1AxEGLnj40QQmI4nKrqMcvjVAni8T+Q7hJqbPzw8A
	 xU5X2qxwiD6O1N5GJTJ2WL30wiovTjlZOEhb37JTjXeTPk7nQZczkJfL2AefiGku05CNS
	 WkAS45oHyvVkt5G9L+F2G1dPbQA/4bGQNCPu+tI4F7ZtT+mumQzGLLER+/oZH7Gw1oLK8
	 JxxiI7/Fz1d+0iEeuL3Imyr+pKGIF+x+meAo9NMU3aC4R3BoBGh4Nd37/It1Bi4c1ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052458;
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
	bh=V/ThF7I1t050e9xVFzuwP9fNUkeM9r7R7SiuOfYoCIM=;
	b=j0mkepSogRNlDgODLuJzXvmuRyh5Ym4H0kbjkQOS1oVNDP5D1yvTCw5ncsQxS0jQGns6
	 27m+Md/odWL03LKGV06xUQ7ZIoDwAaWMrbbPBHbIw3OEgMhX/nKQPj6rhr+/LAYaLm2MN
	 c0lWNEPB8pAKV98L8MaEmIb1VncPFgm++qwavvtev2pCDgbGaoa1IicEMadqUOanc501F
	 u7R/6+LuaHWpRfh9AnDFpFzI1Wt2fFHPIX//n/6xmwtpgqERmP/5SbDkbBpGE3CSDu7R3
	 SAuh90O0x/gPivHRxE+bobk/6WH1K2q+Sz6CtZZf3fGjnEV83xZ+7PT1wglfvtf0YJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=IPCC3W4a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.105
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020105.outbound.protection.outlook.com [52.101.189.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EC3606A31C;
	Mon, 30 Nov 2026 15:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5EC3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=IPCC3W4a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XcgxWzANDcWQp8Z5v6+//0ctCmmdKmEUS0Se7HgpWbKWXivM9sBoz0z4N6ALkv8okLGhOUvPaVCCeTHJo+8dnkpT3DI44hORSyY0764C4NVWri6o5yssPsbFu+NI0f2MwCbETbJRF8mRygyS/rsXNXiyN6UFyCMczKZ3pO4IyALNsxYehc0KVPIhijpeDVYBqKgJIXeKA6OsPJpxoX2ksSRW2HPzDjcYEvIeXwxL/gEXgg/4moigWnb9fc0iMytGAvC7MQA4xuOb8ybwUTxZbqrSAPxH8Ijse9X8Klb3AOlPadkXo4jhpZOGMBzRlSE2rH5vHrvL3+SQ9W+l2n8XgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V/ThF7I1t050e9xVFzuwP9fNUkeM9r7R7SiuOfYoCIM=;
 b=I2/WR2HpETj3LspsHe8Vs/WNzC7vbNUGVLEDFD/TkSc+Db0/njTd8Nxwzk1CKJe0ryIVaeDomXI1PknRBytaPuA2qUa2/uagWYwOKFrjKymnCO5hbZI3eRlY2gaxTkF+t8O45UgADJuWzAlcs3U+6z+4sazMViRHvdrSDQYsr31wLFETBH3vCenrBDehB74nJv03YT3jhYYPQIV4WoAd4RZ3zbS1l5kNLHUahSj4cf9Od0eGJvL6QDtF3oTPa7Cdhj+DgQwqPq4WOe+/YlRj/1C1yrjuXpQgQkd/sWRrqjwwTn3E5XwABW9SDgf4x+vP6Z+kcw/pU2mprZWByA1/MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V/ThF7I1t050e9xVFzuwP9fNUkeM9r7R7SiuOfYoCIM=;
 b=IPCC3W4a8Z+0RKZWW/OElUtiEOVzXJJVLBtWlLCOgMgWwAaa1JZydHyUSLr6148I9CQgcRGHmS+7r2hWd0DYxysVa4zymi8TzKHIkKRy7E7WkdfyIPvu+y2q7i890oq76i0j4B4n8RjmLBA0Fp2kJwYPY8pl0l+CCFqxh/cOubIzt9jT7jw5kCJ8w7+mzxlHD++gWmEePTO3XSDl3nvibmQI7+/BXVmVyUzNMzi8vz4bhr8tjDYYx3EL6oy3+ASWLSEla5RRGBkj4Wr4ylEmZFQKXqY6BkuH24DAUKQZnsUUVTx0egTcE6RydPuD1TZw5wq1LYFpTdDJybJCO43M7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT4PR01MB9751.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:e7::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 15:27:34 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 15:27:34 +0000
Message-ID: <6252c968-bb3b-42d3-b375-3ab6370cdacc@efficios.com>
Date: Mon, 30 Nov 2026 10:27:33 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 23/43] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
To: Juri Lelli <juri.lelli@redhat.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
 tglx@kernel.org, will@kernel.org, boqun@kernel.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
 mathieu.poirier@linaro.org, longman@redhat.com, ridong.chen@linux.dev,
 tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, shuah@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, parri.andrea@gmail.com,
 m.szyprowski@samsung.com, kayracizmeci@gmail.com, weihengqiuu@gmail.com,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 stable@vger.kernel.org
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <fc9257df5e5f4a17ad017384f78ae7965f72baed.1795771148.git.mathieu.desnoyers@efficios.com>
 <aw2HXlwi46s8dGIZ@jlelli-thinkpadt14gen4.remote.csb>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <aw2HXlwi46s8dGIZ@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT3PR01CA0066.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:84::17) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT4PR01MB9751:EE_
X-MS-Office365-Filtering-Correlation-Id: 51b278f1-379c-4a98-964b-08df4ef674e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	beIuwa2XK2t67GEkN2j6YqJrxYr8sWY/UfL561iMs5jHOFM+DC3C4ViTjEngWPVo/1b69bH44906z6LMw9qi/hRmSJGUR59djfaE1bO6PyidwgaaAS4gK2zXFWu1NqvgeDFeNTp/whfCRb0BwluPSy4MS0fCn+SZ1R+gzYesah7OU8oBKvkz6dmMzEw1ulqqPo4QYOLpc5DlEwOs6ZlCNZIuIuZWFjSFoTH1TGUvqPw5kvU52SzlHyfD2cfqxwDoIMMspdv1KcBWJK8TV1UU/pOMkbgWIh+HiiKYq8GOmEiINlDdNoVGmW2WUNMtJpUCL50jUCkleExKlbNFV9+NWVzXVdYDkmuNhxAEp4pfW5TrF7E5UNvTPdJ6rTbCqMXAetl4YRXu32fMnMSZc/EzZkkVNQFJWbD3Oh9Zfam9HO3BembFrHSXPn7M3SJkRrWOVz9QJwXddYtV7oDVRTBjsQhzZ8tczSrJuGSGco8d2qTr7P9+PMIQ+HQRIJrt3WEPAbhgVYRXX96b1egbcjqYYYEKEsyN3ApJCEp8n2HVqTSYiPN2scRFKv7ouznYSYKFAygEJWsSz6D5HAYl/Ny+xkXPu+PSn6ZvxQaPk6knzCM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MGlIcmU1Rm5YbU1PaERTVXNqMVdnR1gwSktwN1JUWHNQb1dIRlQyRXZTQnNF?=
 =?utf-8?B?Q0NiZStsMFEwcFl5WFN5eStFRWdqOWI4U2NrbXZ2RTFBTUxSazBJQ2tQMDhX?=
 =?utf-8?B?K0VVMzJnVGZTeE5lZE80emJCMkw3WEh0VzFHSnZHQlNtT0FlTzBXeHY0aTVM?=
 =?utf-8?B?K0pLWkovYldnUlJ0ZW5UY2hKam84ckNraU1TSFNjdUxRMU1YVGpPSTBrWllh?=
 =?utf-8?B?a0s2MjZEYjlxU0hveWZ1RE1rZXJjTEFhdk1ZZmsrVkZnSCtzZ2tpTjMxK2NS?=
 =?utf-8?B?WHNjRWs4UFQ3N1pYK21BcjZsZkswczM4VEErbXN2SGI4L1Y0YTR1dmZVYVh5?=
 =?utf-8?B?REpHb29TL2toaDNYbWN6OXA4U3cyYzQ4NVEwbWpaWkJIa09CbExiOFYxWHJM?=
 =?utf-8?B?SGlCa0ZsZGxxVFRmRk4zZVdGTVNic3pGMzZMenJZWGtZRjZGZ3IrVkVOQmRB?=
 =?utf-8?B?Y1FhWnROWHlUMjlYWXFHNkdHRDBWclZ2a20xK0M4Y0dETEYrY0RSUWhERjVO?=
 =?utf-8?B?d1pyWUJXL3R2NUlUWTBYa2lsY0J2VGdmR2o4Y3RZUTJZS3RYamRiYTNlZVlT?=
 =?utf-8?B?SDhtbEg0R2ttSGhVS0tBb1ZFTXFMWGJISzVsMExtU3JFVC8vT2RxbFV0UGQr?=
 =?utf-8?B?cUhUUjBaWWN0Zk8vV0xKT3MzVERuU2dySHM3eStIcVJFaGRCcFBUMmNnMGFu?=
 =?utf-8?B?eGNOdEZzQUt4SS9YeDBJQWM4T0R1WHVYVUkrQ2JuNGJCNy9oMmFRb253dnBn?=
 =?utf-8?B?Z20zV2phOFhocEszM05VSm5ZUTJOT3FYTHp3bGEvcDlBNk56cTRYdU1rdUJJ?=
 =?utf-8?B?UTFlNkF3OXdNM2dCaS9VSlVmTXY2MVBOeVViSHF0dWMvMHVmNWdOdXc3blVa?=
 =?utf-8?B?Mzh0Y01KZjhSa1F3Rm0wRzhVZ0FjRUZpLzFTOU9za1B4bzNoNnFnTkxVK1NY?=
 =?utf-8?B?aHBidmtiUnZpV1VLU2h3Z244KzExam42SDZlQXRLNytzOEhLYVpCYyt2UlM3?=
 =?utf-8?B?YXR3NXF1eFpRdHdYOWp3WGR5Tm1mZ0MycVR1UlFJWjd5K3NkdFNKN3Zqa1hD?=
 =?utf-8?B?WTd5WDlGRDdWQ25yYW1adUZyNEx1VlFZYkQ0M0hXSldkbU9jR2pQSnI4ZXE3?=
 =?utf-8?B?aGF3YVBPQ0k5azd4UHVsNWZISzIzY05Bay9TbjZSMjhKbFN3VzFpSXRWUEM1?=
 =?utf-8?B?QWlBTy9HTnREUEY5TXhTTU5HRkc1UjZaTnREQ1pUZ0daNEFZMnh6L2dIalFQ?=
 =?utf-8?B?MmZmNGdocmNtOU1hanhCcVNVMU8xUWRpZWZOd01ua280aFA4SmtXWituYWRi?=
 =?utf-8?B?d084K0tESFczUlNURDEzSldwbnpOVnY2QWlITENDNG9vUE9ZV1ZVYlhBNjJ1?=
 =?utf-8?B?bzNtdWJtNTJFanUzZUNGV0p1c01EeUlhcG1wM0J2Z2JHK1N2MkxnSWNkekpI?=
 =?utf-8?B?Q1hvRzk1SFV5cjZLL3BLV0cxUjE5WUtGVkJ4dCsvcnRPTkJVdTNXQTdGRitL?=
 =?utf-8?B?aTkvYjJxQ2NEdWFPZUQ3clN1d3RkejgwRXpFTVF4MnNTTU9ueFk3ZEVHV3Zh?=
 =?utf-8?B?QlV1aUF6akhFUVNnZHpIUHN6bXRuVmJDNHFQQ3JRaEJmOXJERS9aK0hwNHl3?=
 =?utf-8?B?ZzBndWZBSS9TMVNHaFRxMC95R0lucGtUMGlaRFdFOFdoK3VUMVhudnFscjJL?=
 =?utf-8?B?UFU5MHAya0VqRDZQbG90YmY3Nk0wcVdlNzRBNzdhTCswcDdSYW1xL0t3ZS8y?=
 =?utf-8?B?enhSeUNnNW1lNzZkUXhEbXdRdWVvMW1kZ09ldTBrek9Qa1lCNklEWWdwOTZ2?=
 =?utf-8?B?cDRYVUNNN2hVZnNhbUNaaDlvU1BwNWRvSWdUWVlJR1JtMnlNakR0NHlLek5t?=
 =?utf-8?B?R3ZRL3hGTlljR2dJUmI2NThYeEJBLzhEUmZnOGF5ZUdITnRuTTFBb20rYnZC?=
 =?utf-8?B?UlB4djBOdEltQWo5bUVIancyajZjMlJaNmNZam12ajdLeVZKL2Q3ZlRmTDNV?=
 =?utf-8?B?WlBrRDdpU05ZZHpaTTBzRENscDlTdXA5N0JkSFUrSHpuMlhyMmw2OTRKRTl2?=
 =?utf-8?B?V0JNM0R0Ylh2eWFJMkNZR0NRNnpMbGpPUDRYcXZ6NGdIVTRUcUpvRXAwQU5x?=
 =?utf-8?B?d25WZUNmbTk5c2U0cVpPYzU5NDhYR3Nhc3pjM2FKcVloa0NmRWtRUWRBeTFS?=
 =?utf-8?B?UjBrSmFpL0RXLzVteHJBeGkvTnQ1elVlOGt1WjkyaHJHQmh5RHBCVEVrZVJV?=
 =?utf-8?B?c2YrMkxua2ZGb0dkM0dUQTNSVkoySC9oY1VKZEdYelFobEZkWDhadTcrOWNw?=
 =?utf-8?B?ZVhUZTRzR0pzRGpqSUVYVjR4TUR0dThnZ1RFbVMrNXlTNXJpRTZCV09YbFFu?=
 =?utf-8?Q?DCF7u3bFBRWUM2Iw=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51b278f1-379c-4a98-964b-08df4ef674e2
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:27:34.0559
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p7PzfWwi+wrQ/gEBMd/8GVV4mLodF8SFP7+kFwyjxS+hYnaOqwmZ2YAEIHKSTS5mKXSICK5negVX6jiTKc5f/j2KwwdlNEBKofxwHGhc/4Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT4PR01MB9751

On 2026-11-30 09:25, Juri Lelli wrote:
>> Cc: stable@vger.kernel.org # 6.16.x and older: 8671bad873eb: sched: Do not call __put_task_struct() on rt if pi_blocked_on is set
>> Cc: stable@vger.kernel.org
>
> Nit: the second line looks redundant. Also, tryget_task_struct() is only
> there since v6.12, so older trees need something else on top of
> 8671bad873eb.

Right on both counts. The next version drops the second Cc line. Its
changelog also says that trees older than v6.12 need
tryget_task_struct(). Commit a8532fac7b5d ("sched_ext: TASK_DEAD tasks
must be switched into SCX on ops_enable") added it. Those trees need
only the helper it adds to include/linux/sched/task.h.

> Would it make sense to give up after a few tries, warn, and fall back to
> the top waiter itself? It is blocked, so it cannot go away, and a waiter
> with no parameters of its own is what "sched/deadline: Do not replenish
> a boost from cleared parameters" already handles. The boost is then less
> accurate in a case that should never happen, which looks better to me
> than a silent lockup. Giving up also puts a hard limit on the time spent
> here with interrupts off.

Yes. In the next version, dl_set_donor() reads the donor of the top
waiter at most 8 times. If tryget_task_struct() fails each time, it
warns. It then makes the top waiter itself the donor, with a reference
on it. Later patches move the loop to dl_top_donor() and keep the
bound.

> One more thing. Since this fixes a use after free and seems to stand on
> its own, can we move it ahead of the rest of the series?

Yes. It applies and compiles on top of the first series, without the
rest of this one. In the next version, it is patch 1. Patch 27 follows
it as patch 2, as you asked in your reply to 27.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
