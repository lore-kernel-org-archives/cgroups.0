Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430251;
	b=WG7fIeBIqexNQYiQTI+I+mJYk2XWzzHWegzWlVCmstvift+exghKGwG2F1wfYBWgIJEh
	 nYSNoeivcGMYyXdK4G78bYn8OdjINKKyXCe3JNagxmeQYmq3QWtS9oS1sZ3Y3+g5UY1dH
	 lm0lGVccNMt45SYK/vZ77X4WAs5f1HW6S1Qnkm95nO0DxcqRjWkVoPJp/UoQLJD/Slcbi
	 t0KqWvfiEVvjmyslnD1HlHx5QDm0ZAt+BZ1RnDES+mBjPzrd0YIyR5R5whCkdZNM3mOey
	 /1cNR+rFGTfwNLWq8lHEqjmbHsqvvu9Cyklb3HwflBlW7hOsoF+nTfraINtDKEwjIwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430251;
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
	bh=iAPR99FQbp6JK8Sqv3dC4K/MKWg/pTt0FvK9LzrjK5A=;
	b=32qq186yJvknnOeQTHD5+ZDu/eMeVBP+Q6weBJ/CgxfDAAXIAfMpgIBNU4FSy/fX8/Ki
	 kiLfXvQWJOMpZFU0dyG9y3oBlyR2dqTQQtuh5wlIfXW3KuFjdsjgU0kbikzKM73J27UKe
	 ciMkKGSwb9OqIJyjkd4EfWWrxy9YP+F25/hn+WlI3DdnIWtS0wzDUfvRa92aWcgdP+mi1
	 sTOx4HTugmuHHOsaE69oC1Wm2moOrA4rvdrS1UmdJBiSMrRKjwm/OZT6JBhN/Qu8FvQcQ
	 kBajimYmnp4BKvsVRNBGvDG1VJd/ZqUyH0rW13kNba+J94yo0q+owxEYNRLMJMPTUPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=ND3tz4Pm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.80
Received: from YT5PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11021080.outbound.protection.outlook.com [40.107.192.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B41606A31D;
	Wed, 16 Dec 2026 14:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=ND3tz4Pm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j5U9hmdvEbm8aNCjjbDlUIjnRXOTE6RUdbCzQOxqbiZULi0eY88BcCNXFip+QYJiLMXSilzcwFpy1CyN3NSt0JIZCGwZAzD1YeqfgPzvjuM90taj4VdwjWvwQyBVytg+37AMx87F+GHhhXCxKUhjgziyr1KoRxduv5gV+L8O9S3TpwKmVPgbowXbvqjpJIvaSOsAsyI6cB/nRw7zFKnYoM437qU7IowdCq1IfVudG5jr/5/m/ipokUuUVUI58nUPHKRumlut72ZFwUSu5X0dsOdbisPE+aAZCSYlTSVhSgLgg+tIn+5WqQGeMS6FT/YzAAOmxeLSE35VdqddTol5/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iAPR99FQbp6JK8Sqv3dC4K/MKWg/pTt0FvK9LzrjK5A=;
 b=RklAAavgTp9fhuHlgPZUxvs+HBlJeETG8FXFReo4FDC78BjCcTIgTZeF/u9UaM2b1TTt2PaFp7fKIdUUN7/Oic65biS9ySQuGhNPWqhNspjTeY92YOkU0nl8G/x3vn4koC+pRY6Kvvm3DqHDOX4HWNfnTRZD3r22oyAILiHqoCABcbfi93Is5kHdHNruZGhTnxZsmasg5RBuwfHLDSyGKzNF2dYQ8jzITsbfSigSOLZlucUSa7yfxZOiiGGqResC5vP3FZmEfgei5R85aen6ubXkIV75NfBtWHQ/vyRSONBqYWnu9lYdo9WG9wZlEitdIL5w2AFxBYl808H/h7V+bA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iAPR99FQbp6JK8Sqv3dC4K/MKWg/pTt0FvK9LzrjK5A=;
 b=ND3tz4Pmkez2w+H6htyFZIekgAuHbO0iIHNxdyRJJs811xUvWC7whPaUhFRYiiVBDFxHTD7DvdiBKeaIc5i6hiAoK7luvnhzlUDTNXldCIAewe3/ahpfZrDZxKClpGQJYp/H3tmJ8ei0qCiAcM7UIDrmOw7PmFZPtOZbpi99/mUCfyKVDSYtMMxVOTINXmLQ9Van16CPiGQPvzRdVTqgawVlaqeOKMVztYB3MOkUJOE1nJePQkINcsm3GEXK1Z6SRmzE/f+11CM4Hb6wgnYJPXpw0ODGKf49LVjTRI6WxU+3+m1c1J3cuVWdqtXX8jtc7JQ5vbXEkBVhYeA1CMeGAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQXPR01MB6464.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:4c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 14:10:47 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 14:10:47 +0000
Message-ID: <075ed31b-9b33-4f15-9bdc-5eace91034c8@efficios.com>
Date: Wed, 16 Dec 2026 09:10:45 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 09/58] sched/deadline: Keep the deadline of a departed
 constrained task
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
 <9bc3e33d5f205d12642c5f5ee30e646e8a80ef6b.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayKXK7pWudfW_tlR@jlelli-thinkpadt14gen4.remote.csb>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <ayKXK7pWudfW_tlR@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0037.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fe::10) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQXPR01MB6464:EE_
X-MS-Office365-Filtering-Correlation-Id: 254fd7e8-0a40-4ba3-ceec-08df5b7e616d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|7416014|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	sE+Ldf8bXHY0LZ6D12UGWFdBdSUxJmMN2dmwHmIIS6+W3tR94ZwJftQjiT+KF9B/RFu5aPSZk42FZG7tAAnwyLkiWDKkoXcd4gOQ2LSWN8iR+zV5z/sdGgfIo1kDuTZlkxaHZ6J2oq68LrekeQcelU8pprEkYHH35MVfXAOoibZR3gqMjS1UeSJiT5lWUg7rIYXUNRSburv+pCoP7ZDEYrbWgCBWCgDRGoiO/H32VUUG9so5Goq19owGFT9sw6oWKnNmuzb8iSmc6UUNLU0Btl20iHD4I8zpQ6+AUgxA/eUzfJWjoGwRMxlNsfL0cA6r+zzZh8DoSA4cnaZtU7g8bo7GNBNjp6r+9KY9lnwS7qXtYIMpCoG0QmA2QQiITGJoWH0sLtFFHJbJ5Dm+vyFsp8kw035w4cw/OWuZHmbYweRWrV84HIW8elEcDLMUKSiFK9XHN7jQffvGDLSBOT2ZOngeqlcf8m5kqrhuB36GcZlpCcw1Q+3tzyxve4aU0dQMMJf5RxXxrtlBQm7De3fzYAK1RajreszcLicHr16OyP9d//Kd1ccMm2Z8OGZ6X+WBh6onYSgGMtEMXvqn+eKMHj5VqI1jdAcsySqr6n5zVK4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(7416014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eTR6ZWx5dVJRRlpXbTZUNmhvclFLeTdwNGNRT1JIYWlrbDZrNGRxMCtCSk5V?=
 =?utf-8?B?amtiZ2s0OGdjdkdIamRWLzk5UHNMWXk3OVk4cjhTbnlPbFJvbFJTWTl2RTZr?=
 =?utf-8?B?cFVMQnBRbzdhaS9zTkRCVUQ1cGVHTXVCYkU3MEdIeFZ6VVNTYVdNOWcwaEdl?=
 =?utf-8?B?Ly9leU9pSFk0VVJqTFB6UGxrZ09TUFZjT1JpUG5EQmV1WFpyY1l2RXltMXdy?=
 =?utf-8?B?SXg0QUVmb2pvZHY0YnNCTUhhNjNOR3B5RkVBWVkva2g3WWc3RDdGMFRuZWZa?=
 =?utf-8?B?dTVQdGw3bGJvYUtpaEdkUnR2TUhFZkhKZHpISUY0VGZrOS9SbC9JNzFRU0JM?=
 =?utf-8?B?VjU5MlNZYVREb0lpVlZIeXJFNElXaVRJQ3dGOXJzNkFMbGsvN2ZUcVo5Y0t0?=
 =?utf-8?B?bHZxZlRiaFVzU3JIbFR4aXZMOFV3eVdtWlpjY0lEVUdCcEl3OCtva0tIdlk4?=
 =?utf-8?B?UDVDNzdDYmVyWkJEaHN4VXN2UWN3ZFZLejdyeVVRV1NVMWJLRlc3NzBjampL?=
 =?utf-8?B?ZTN6YWc4K0E5ekRWVkxuOXh1ejc0bHZaNDhiTkNYK3pMYit3TzR0c3V2M3Zt?=
 =?utf-8?B?ME44UExhQURPS0RvdU1ZQ3ovWkJlUUtyNTJnRzQ4aG5RNTVCMlVTaG05LzRE?=
 =?utf-8?B?YURvYmFLWEg0MCtsWWk5Y3ZVTnhhbUVHUDJrZ2tlNmhic3ZzSFEzUmVHbkdh?=
 =?utf-8?B?NysrRlo0bjI3MmdSa3RqKzMyTXpIV2lxaGNlcElONlhudTY3SGtodFRSMGh1?=
 =?utf-8?B?SlFWN25tbTVURkhYdVZDQzJPZ1dVWEp1RkJyTEZnVmpsVTNJK0lrTjFKWGNm?=
 =?utf-8?B?MzRKclE2VVM0OXA0cVVJelhHS0pYUVhsQTJyWjVBcW1LRTJNTXR2RWdIS3cx?=
 =?utf-8?B?RTFUZ1BteDU1ck42RHplcytXdXdJR0tySDRvOU1SdEoydVRZY2tKbFVtWVo1?=
 =?utf-8?B?SUxrb0xTTXllb1kxN2o1STZoWk1CZzFCVkZpekhLQVdCWGxrRUtqTk5IeGVO?=
 =?utf-8?B?bHVVaGd2YytJMDR2RHZ6UFFHdVZRWUlJWC9BdkRuOEtNUGcwR0RCVGxiRWFZ?=
 =?utf-8?B?K2NWMXgySmlEQ0t2NTNpSTlmNDRnc1E5Z0xRSHl6MjNQSFNKdlQ4ZUxLNmIw?=
 =?utf-8?B?RFlld0ZCTUNBZlRRcFdOaE9yMnlRbWFGMTFSd0NORllHeW5yVExodWpMSlF6?=
 =?utf-8?B?T29adEFGb2I4VXdZUDdQZnZpM0JFdFFMUkhQUWF4MVZYbFlOVk4wOUFsbnJG?=
 =?utf-8?B?SVRYd3RqZUJhOXhSeGh2QXo0NWwrb2Y2YjBWblJURjI0WVoweEVvU0Qza01v?=
 =?utf-8?B?N0l4VFArM29id2tXWnk2MGt4WnlpOFQwMnFFcS9xY3g2eStWZ2t6ejB1MURG?=
 =?utf-8?B?N1Fnb2ozbmIrSWVVR2JpMi90aDcyb01Ca2lPa1doSG9KMytsRDA2TVdXTlBl?=
 =?utf-8?B?TmtxY2pGZk01YkZsdy9aZi9MUUJWd1dJZi9hYjRNWUZINzhCYUc3L0hPVTFK?=
 =?utf-8?B?ZGdVelJTVHRPUGVTN2EvWnR0UFMyL0JOMmlvZDN6L2xIU1JrdlZJb0V5SGJQ?=
 =?utf-8?B?WWJkdWF2QkZSanVnZ2JJK3ZJeFRid3MwdEJLaDVnVUZ4NllialpmTjRESXh3?=
 =?utf-8?B?SDZGdHJudnlnejhwR1dLUkpBeThrMzlLRjF0SnRCSmFwc1dOaElJOHd1Vi82?=
 =?utf-8?B?Z0syTnBzZ0NTdlI5K2h6NlVSekRQMHNMS3VtMkVrVEQzeDl5RS9Qek9VR2Zj?=
 =?utf-8?B?MFBUQm1qWllXM1dSVnlaVXZ1T2dQeGZKVmZZbGRURzMwYm8rL3RqUlpTY2sr?=
 =?utf-8?B?WUFZWUZWSlRicm5oZGEydlFEaHdoZHUwSExxTUlvWTRUWCszU2lvN29kSVQy?=
 =?utf-8?B?NmFNZVJ4RFc5K2NURDdMeWxzT2xnYVVjVFVBYVU0QUdvT09CNVhvYUR6RVlD?=
 =?utf-8?B?eE5xUVJ2VUZrWFRtZm0rMlpVeitTYUdSQ3A1QWgrVTNERVovNGgwbEhLL01B?=
 =?utf-8?B?NjByZHd4TldMN2ZvY3Q4SS9NaHZpeC94VlJ1ZTRvTTh5Mnp3NGdmNkMyRjUy?=
 =?utf-8?B?V21mWUtxNW11dXREMURyeXo2RllYS1NodVRPdFFOUGQ0bFlmYVB3dDEraUkx?=
 =?utf-8?B?bmorS1I0RVAveDA0UHhRWTdnVXE2YWxha1pQSHNGUWEvdFM5dzhZSytweDNz?=
 =?utf-8?B?WXhLdFBaOHgxWHVyTTJzeTI1Ry9aSWp6YXNZWGR1NlBsUm5qVlZIRHdRL08v?=
 =?utf-8?B?a0VTbXhESGJFNVNaUVVaOUMxYlJtVldIYkt0cUhvSUhSQThobW0xSmdkd05u?=
 =?utf-8?B?SHd1eVhvYnFUbWkrSHk5MGlCck5rYjIvdWxBcDNOUkM1aUtacWhobS84TWds?=
 =?utf-8?Q?tXtbDZ+TuYHGwoI4=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 254fd7e8-0a40-4ba3-ceec-08df5b7e616d
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:10:46.9563
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nrAe99LzeHV1isfH8gF7PRIufpNLJzWTigkmfNW9eqE2jZ19guGRE3HYBhxAhRTsxyyCGJvbhXWxEQL+utepdLdi0Fv7sbh5LEde2r6O3LM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQXPR01MB6464

Hi Juri,

> On your cover letter question (a boost that starts while the departed
> task sleeps): yes, I think its wakeup should start a new period from
> the donor's parameters.
[...]
> So I'd drop the kept deadline when a boost starts on a task with no
> parameters of its own, sleeping or runnable. Then both cases behave
> the same, as for a task that never had a deadline. Fine as a
> follow-up, I don't think it needs to hold this patch.

Thanks for the answer. The next version keeps the boost behaviour as
is. The comment above dl_release_params() lists the sleeping case.

> Nit: I got a bit lost in the list of limits in the changelog.
[...]
> Maybe keep one line in the changelog, and put
> the ones about the kept deadline in the comment above
> dl_release_params(), where whoever touches this next will look?

Done in the next version, with your comment as you wrote it. The
changelog keeps one line that points to it. It also lists two limits.
One is new: a task that leaves asleep, comes back and leaves again
before it runs holds its bandwidth until its kept next period. The
other is the stalled inactive timer handler, which you asked to
list.

> Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks! The code of this patch changed since v16. A task with an
implicit deadline now keeps its deadline too. Otherwise a constrained
task could come back as an implicit task while asleep, then leave
again. That second release would clear the deadline, and a return as a
constrained task would start a new period at once. The Sashiko AI review
of v16 found this. The title drops "constrained", and
dl_release_params() now keeps the deadline in every case:

    __dl_clear_params(dl_se);
    dl_se->deadline = deadline;

Could you tell me if your tag still holds?

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
