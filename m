Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797428979;
	b=dolZLUaI26nxoUUwpgBJz3lc1sDadmKdVrJh9Q4onrnBKT1s72J7qruFU1rGw3ZKutpe
	 hRfOz0OG0Rfrmqq0nyLeCKDRPYKz9nRxLxDhuOXRbT4a1CqMWjvCaeFHxf8tENowpch+Y
	 RnAOg9xoPI/t6pPCTmZyGLZbe2VxU3EdZejQg2uBr+T+ClRQNzzJd/HJU1xUf/smLCz9H
	 AGBoZPe7H/QrAWqpxucEfQ7uisbxaGKO0qW97R7OQw49MfYNtYpOwb1DC9Tb6j3C6O3/A
	 c/RmvAVOeD/yv5F/+iQKyStV7YJmPK13kCXGHqGvNuMpcDUsAGdER53Iv6PAXarKPSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428979;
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
	bh=cxwuamPeH383vR8ZW6cYYRy7XRwDo8dgw++xgencE50=;
	b=ee7hWaLhMsZyUA/orio9IggGuRHngxboy9S35FoFXX8SkANeushuWm060UKvOuNtwK4D
	 C12vHxhn+UCHoxyhlnDX6R3HASSgOub7xW0ggBldG45LI9carddfE0BIPFZMIe9lOAME9
	 NlFaDqc6xzNwa2MCETpsqR+ln0BijwtvXmIS7IsR9IJCAJp2OAjEeF6/mjoaFB+ycTZTT
	 sh2h1Ndviay/fzcowBO7ocmL2abWVXA+/pUTPbtRetrQNJrWCls0rU5jMbrDw7P+Y1GxF
	 k2NPll12EO8D7+Xo8ForLBQqWqcUfW1xu656+ydzYO46I89IaSyev4W9p4UOoBifmxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=uBDAUTov;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.123
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020123.outbound.protection.outlook.com [52.101.191.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E54606A338;
	Wed, 16 Dec 2026 13:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E54606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=uBDAUTov
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AZghhjttuq3CDWVb7Z6CW3AnA1BBbZilg0pESt2twzMN/E986pZYagnpqM/b6rtdQbCwsMPxiWGuKvdgFyHoXXVvXF+kFEHvs7ex+RpqZxr4FUfI0Yx3Dtg43hwEffjXSf6+NaoC5rRTlHP2bOXqLb7umwGBO79U1PjvM0W/vbWtqz3H2vzbHLhRl58iAGqE5nP6d+vxqYvfdp/9n2eg9aHScO7Ayx0zFRtXMWprp8SPaiet1Sf1HotNH4DaxXIzen+U1V3LmhxXEMrT7jGMd9ucLV0dnfKZjKN1xotB4qHA6uUOXDi9+BtpHtQN4fIuVSqspKiWCTLp2xPznotgQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cxwuamPeH383vR8ZW6cYYRy7XRwDo8dgw++xgencE50=;
 b=I/X/4jgnfQQnBUwyj1sIU02H6+HGt1m5cTsiQMfIO8uHunJhXTrx+456n/duNYIuv3IwlrsUXVIF7wPuldu3pBpECPmx59r38GVTwtC22R8pFKPkZ+2+x0Jz3i5PucDwirPO8IVuG/g9KFxhvayrf6l92GyIrv6YoRLfgtUHoYg+x7XRjkv9yN6smZGkNisIfiMFSxZiNTXeSMwZ+g5i3K9ZJHXJAfS+cky1PZn/fm5mLtIy4yvxgNMKyAXqGQVg51qE+Y41bvT7gJdjcdQ5rWRMml8h5S1QtstEMrXE7aiK3EWR17qfjfXNbTJsVu0YVG5JfsYOxenmX90MCl3zWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cxwuamPeH383vR8ZW6cYYRy7XRwDo8dgw++xgencE50=;
 b=uBDAUTovwtmmoylHve5Z9M1lMmEl0m2OIReM/r7msk9yE/NLkFswRjXuRWlC5ef+FcyG98v4nEoLQTZCbwKcRBkL4ue74myMo+ghlCA+9LwQLosKHeaEYeRgoM2vRqTkJJowf9HM8Go4U9VaefGyvMmZ8z6ZXEF72jcvvTXQP6OffiYkiJfOvdj45TvbVAMUKpzZuoYq71+OkPBwBhZD4/YbOHDtgRVjk+0NLZ853D6C2cJbBcaHqi+Wk2gIaxtRbGrmlmUcOXp+kOU8OFx5Ba9mnw/hg+6R+V1+jOqAiZk+CQl4o6Ht9GHQBviB6uTUje0Y+Hl4MNnhgCj9nkJ2ZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQ1PR01MB884671.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c00:106::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 13:49:37 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 13:49:37 +0000
Message-ID: <2c7ee82e-8f1c-4955-af0b-b58551cd72e6@efficios.com>
Date: Wed, 16 Dec 2026 08:49:35 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 06/58] sched/deadline: Clear dl_overrun under the rq
 lock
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
 <5524d68937b5f9c27e71d1e7b3079e1c2d43d178.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayI6gVnrEgIsrdxP@jlelli-thinkpadt14gen4.remote.csb>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <ayI6gVnrEgIsrdxP@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0210.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ad::13) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: f249fd31-49ed-41ea-46b3-08df5b7b6c73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|22082099003|18002099003|10067099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	+NvRUbb1/leevxa8jK2Rsd4tYhAwIlbhPNoVypdVZA85LKd26JrzeJE+wRavqVIeQ0sJsfOk6D62ZCAXs/nJmMqf2BWegJNBfvI9uIBt0H7mbouSG/SF8OdAfaG0RxmXuwspYzHDdw43FKozZZr0PmwgrNfKks8iuolDa6xq5TU2BVPCSU1R7063bl1lCZYyhzbLh7TrA4FG+vS4trvRASpFiEQ0JBqaGOwlsrbXgVRaElmKywzqBrJD9LSRAj5eQcBXJQL+aGecZd0W6MRhigBK4d+HwJoub3Fa/eloOmz2rmtftsG9rcCreb4ZTI1VqMzCMB+C/xqiHPqCggT9wyNUUdNnKNg1rdqcN0A92iFhRYC2mC8r/MU/YaKl85a08hVCZWgMmQZNBXZBpOxRajYQxmAZ9vVmzjBe3U8+rpUjC+xmf/IOg/ydH3yJAsW18Sf3/FEiWyS12dt9QJJx+0oYxqc03yYtI+x70c/ZPNBj07Qpx78QAsQ8ubSeDjbVEkZk9Khl+U+aZ/SxlDCpGbYUYbtehCkgHZAXEiuysoezHgbsBrPnYrQl3hTok2g7p3T4YBnjqYb2wbEk3M6MkHlS4vR45+pO2HNHM2Ie/7s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SGZqT2dIS3RmK0NnVEFkVHBXWTN3SnhWUGRna2ZiUTVTYVVMdkhpK0ZrVVJV?=
 =?utf-8?B?em9OaS90K3BGNTdnZjExa3phSDgyMzJiOVIzbktDNGpkMkFOVnhocGlMck1h?=
 =?utf-8?B?TVMzck1GUVJFNmJUVmttb0ZMYnFFQlVTYXF3a1ZvZ0ZWa2FNOXQ0aVZnSGFG?=
 =?utf-8?B?UVovOVhJcitTUmQxZWFrRTJwTVRBTGN6V1FCZ2k2TERLQXJ4K1YxUmtGa296?=
 =?utf-8?B?QWYvVStPSkQ2dmR1TDNZd1Z1UlBMU2dTL0wzdjdZaWlvYkhvYlFzNHVJSkN4?=
 =?utf-8?B?akRDbGRKNllNUlRLUGxzZmlyMmgxeFFvd21ZVFk5ZTRnRjF1Tlgxc29lZkx1?=
 =?utf-8?B?MjRrdHUzb3BmejN6a2hweEI0VzJzc0FSeEFCNDZkWmpxcDlTRWI2dktwdTZw?=
 =?utf-8?B?bDhua3VrMVpzOFZiRWhhTzNaVTIveEpoaGlSYVVRT0JsSUZLczVYVkpZZUtJ?=
 =?utf-8?B?K2c2TjRKbGEvbnViZFNoM2lDUmd4ckJwR3FvcU5UbG9XdW9SK2t2VlBsSTli?=
 =?utf-8?B?UU1hcXozZkJJbkcxSERaY2dPazZSdC9YQSttUzVaeTBzUEw5SDdoYnFaWjgx?=
 =?utf-8?B?QlJQVWhCY2hoaXlrOXNGcXdEcU9MT1ZCSlM4OEw5RVNGWXovT1FmOC9hZmRC?=
 =?utf-8?B?U3YwUlB5T1gvVk9iUHp5QktKdURiNjRKQUgrdFhRUkpKdHBrNERjakZXazFy?=
 =?utf-8?B?bDVuVVhmamJFUDU3UWVYY2hiVzhDZXY1VmFGYjRPOWFzclVrMlBKMkdVQnhR?=
 =?utf-8?B?MEIrUEtrSi9VMjlrMkFhdk9YVjZBNCs1SVg0NEx6Q3RDeDBtbm5la0F6a09Z?=
 =?utf-8?B?dXJ4UG5KbVRnRFRWWjMzUU4ydEliOU9LcWEvTytENVJSa3MwN0haQTAzb0c4?=
 =?utf-8?B?UE1wTnR2OXlUU0lhSnJPbXRmUkJEZjNCSkVSdUhPSmlSMGZUbU1HTnVpanox?=
 =?utf-8?B?QjZUNlpUeWUyRDdDRjNxMGp3MTRhYnRESnM5am1aemJpVm5FYTV3SjFJRU5z?=
 =?utf-8?B?QlhZTFFDTU9CczRDUXJIYVMyQlp2MlJMa1pab0hldytRak1neTVQa1ZlUlA4?=
 =?utf-8?B?QVl1dnZMRWllbm9lMVZBV3FCT3kvV0c1Q0NHM1IyKzlGUGI1SkFFYVEySDFI?=
 =?utf-8?B?WmRpcjAyTFlCQlBDQ1dZVTBtd2ozbVlQTzdBZjQrWENaK2h6R3VDSkJwMVlK?=
 =?utf-8?B?TDI5WWp5bTdaUUpKNnhkRytnTktWdWIva24vWThOWThJY1dubG1qVUlkcklh?=
 =?utf-8?B?TERTelI3cnFKWEJKcFhobDhrVVFkSU9PL0p2ZFBac09Sa0U0M3Bod0Frbmg2?=
 =?utf-8?B?b1pORzZWZzRyS3ZKMDN5WmUrekZnb1BzRWlaZG95ZXhrMmJqVExUaVFyYi8y?=
 =?utf-8?B?ZDFnU1hnQ0JhZDhwOTJwOXYyeGErUWNRTThETS9HVWtPUEd0ZDk3WDl0bVVJ?=
 =?utf-8?B?RUdNYmExRTRVME9lUlFFVURuR05UcDhIMnpsZ25WYVEvZlRaK2Viay9qbkcy?=
 =?utf-8?B?SjRZOEVlQTNORmxFZHU1S3dFMmpoeldJaGhjTTFXd29zZmVpTmFRTzJBbi9Q?=
 =?utf-8?B?RDFGTkF4dEV6djQ0dytIcUlERWpzcnI1ZENEUXpHbU1RcUNrTElzdzE0WmMx?=
 =?utf-8?B?QmtYT2ZaWTMxcnFhZFZtUXFZUzcxRHhwcDBldi9LQjVxSUthRUsrWnpzOGZx?=
 =?utf-8?B?UTRNZmJ2Q0JOenhkd2t5TmRQZFBJNE9VSmpzbGIyazRzbWFDRVd6VlU5RFpO?=
 =?utf-8?B?UlhUL29wWmFHbXMrM2Q2Q1Vna0E5WHNXVlBCRFpLTmFoVm91QVgzUDE3Zmxu?=
 =?utf-8?B?SkEreTdVTmJ6czR5b28vK3VsTDc3MmpoL1hkaFFvTXl5K3hIeVlHeDJnRDcw?=
 =?utf-8?B?ckk3VExmdzg1dmg1MjAwTUV6NEtmLzAyWkF4MFFPVjVmNjBnSEJCMlYrZytE?=
 =?utf-8?B?dHlvUXdodVpjZU1FcmJHOFQ4WFlMUlNYZjNsdXMxdm81ZW9NdXcwQktsaWgw?=
 =?utf-8?B?T2FRTTY4Umo5UlE2NVllNEVJYnZ3Q2gzOWFrUmxYeldBNVhaVm5xaFU2VVhG?=
 =?utf-8?B?elROcTgvWmZYcHZZK2trMnFKMThXTGdBRFd5YzNZdXpySEY3elB6bnJkYjFZ?=
 =?utf-8?B?UnJEMC9JUUV5WUhDUksxZzkvcmZFblkwYnMzRUtwcFg0YkliVjRwdXJpaVdq?=
 =?utf-8?B?d3FQbDlxMkdqRzZjN25yaEhkcmxrVlhMay9vN2EwQzlaZjlBd2tyeFZrTW1C?=
 =?utf-8?B?b3RUNGVMYVhMOUFwaU12VzN5aFpmdTVqWTd4Vmx4VGVqMlg5ZnVmZndSQnNJ?=
 =?utf-8?B?bTE2T004ZnY4ZmtiK2xsVDl3UzBIMyszcndpbHBvUWZMZ0JGQkVOd1BXcENq?=
 =?utf-8?Q?LIvOmf967s/b7pvQ=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f249fd31-49ed-41ea-46b3-08df5b7b6c73
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:49:37.0379
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nCGNGFD4+Wcku/pXuf9KImxMQp2MldxxKk0cigM15m3/OgMqdCC4BapJC3qrqgLgjc6PGGviOMpLBqsiCT6NpFJTlhTJXsm9eci64sXciuk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQ1PR01MB884671

Hi Juri,

> Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks! In the next version, only the comment above
dl_task_clear_overrun() changes. Its first line adds "under the rq
lock", and the return value moves to the end:

  /*
   * Clear the runtime overrun flag of @p under the rq lock.
   *
   * [...]
   *
   * Return true if the flag was set.
   */

The code and the message stay as in v16. I will keep your tag, unless
you object.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
