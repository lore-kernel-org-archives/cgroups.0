Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796384779;
	b=cN6xYpuTWXuZ1wOMTBhA145gu4CjTvvVvjabkMZ11MfZuBoVNB8fxl3y7GVH4MJsaaF+
	 X06NfHdZLAOCuCMlrhieZNWWjqAZWnPRbcdFXInGRe87hNvjD31B9LJcjzBthqA1XgIwZ
	 dJ0TxCKDkQLtRjUQhNJB/2fFuYbvctQ3X3TZUWgd+q6nZzEm1D7p38vrAjP9Wm3cJq/sM
	 gTbdNAazjVX+HBRvGfc66rYN1z9tihI8nav/VpDysJFoT9uJEcp0UyGOdZLdi7wcV1/8z
	 Wj0jnqjd4XwmEuWEYJzzlrzKr6MKmo3BfzWs3W67e38CMagjL1mAopjuMejSWTKD//w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384779;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=9q6yVRRMNk45vdbYsOb6FtRO30nMx58i5aH3gRtRAyE=;
	b=uJRUwOSX4yHQi/c7ar/RzFJWk7U002z+r9hkFiEN3/543S/AwV/aVQXI2hHmymRzYhlf
	 6eeN2FpkzpGwZ0owmGeo2GbAIrMyvjQwfKrH72yjgSmWXkSp+HDS124bimDyOrWUkADan
	 yvO+eCxaY3I2EA3h1ZR1kRSxoklwYZlz4nZNFj0DAV+DaQvpmb2an6hkBNb0dV70Ys3QU
	 F/nt4N4wr+/rxSsd/IbNqpf4GRPnTPN0GN9QPV+M8/2YfI7Lel+KxBRU+3zCltV0WKjyR
	 dac6u91nbyN7dzTD1DYJJV6+vGyolxCMFI9RIaP8YU5dKUWme2glVaUlHktuAC91aSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=santannapisa.it;
	spf=pass smtp.mailfrom=santannapisa.it;
	dkim=pass header.d=santannapisa.it header.i=@santannapisa.it header.a=rsa-sha256 header.s=selector1 header.b=1HlpPSwv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.104
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023104.outbound.protection.outlook.com [40.107.159.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552D2606A32D;
	Fri,  4 Dec 2026 11:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=santannapisa.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=santannapisa.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=santannapisa.it header.i=@santannapisa.it header.a=rsa-sha256 header.s=selector1 header.b=1HlpPSwv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=am23H70r/l5DmVhZkp70ZfoqWZfdWKVm59YRLQzJigQmn4brLnEIBKvhBqlOLEmAfHHsbkOqFPT7bbrz2lcpMOTtUo3NFK+Z7NbnB+c/i3pyaQ2sjboZ8pj4fO2PRi/of2OOuxXei0xfOvStYbTquBK2RLAa2XZ2+CyR3cDZL00ooeivEbgaFPE3yUVNOJZjANTPcwbbmcnUMCPQ9OOwb1Z5iqoa0E2dHOyCDI9rKKkBNrhW1+7poKoy68GFwjruOR1DZEEu636QVDpUTcB8K2CmJbdFS07slxNscHx/B3PTDyAqXdG4IQkosg1dSqIO/gtvoRa8qtgFAQmJC/yZ/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9q6yVRRMNk45vdbYsOb6FtRO30nMx58i5aH3gRtRAyE=;
 b=DgAelMbelQqcZAeF8kJyvl1t4cBrKgDerNmrvN8g1I/ysUwFLz5Fmx4z/lID6DpltHfS/AOHcDrV+Qelxq2NcdtCo03pIBljYJ4VhK6iGYgiYOEJTeVaq9EFUBokZCbTFLR2rOxoL2JfXjGhmtSBj1o5Ae7UnIjSmW9czNcgCGcjdMdoJIfFJTdo6WAxIFp9t5mr8meW5Wx+pOkm3/7QbxgGkJaKQaFa3n3GUZJGJra38FCCtMi4r+JKH1KDfn3IKfaV6xLR8fe6XgsQg6+m7pbtuXuIQSNCxVl2OPxB4WVnw8cJfFwNZS2ZWyki4UUWqVjctLAuJmzJf3qdNyf+ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=santannapisa.it; dmarc=pass action=none
 header.from=santannapisa.it; dkim=pass header.d=santannapisa.it; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=santannapisa.it;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9q6yVRRMNk45vdbYsOb6FtRO30nMx58i5aH3gRtRAyE=;
 b=1HlpPSwvxnMefqwTOB8CaXyxPg+dwH3maMQGOSkvhk3Z7Hi2yd/41D6vLYDrSWCBCnPlNx5anqU04se40YadcTWZ/bDc/mLO8dhhQZI77lrE0nzOqQDFhZpgXja3gh3hrFUDw8MIRA8Hb8t9uODE/O0hcw8F1m26CdLUfUHBUqs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=santannapisa.it;
Received: from PAVPR03MB8969.eurprd03.prod.outlook.com (2603:10a6:102:32e::7)
 by AM6PPF8071EDAC7.eurprd03.prod.outlook.com (2603:10a6:20f:fff1::923) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 11:46:13 +0000
Received: from PAVPR03MB8969.eurprd03.prod.outlook.com
 ([fe80::26c1:111c:f60d:f9b9]) by PAVPR03MB8969.eurprd03.prod.outlook.com
 ([fe80::26c1:111c:f60d:f9b9%7]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 11:46:12 +0000
Date: Fri, 4 Dec 2026 12:46:09 +0100
From: luca abeni <luca.abeni@santannapisa.it>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Yuri Andriaccio <yurand2000@gmail.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann
 <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben
 Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin
 Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal
 =?UTF-8?B?S291dG7DvQ==?= <mkoutny@suse.com>, cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yuri Andriaccio
 <yuri.andriaccio@santannapisa.it>
Subject: Re: [RFC PATCH v7 06/29] sched/rt: Disable RT_GROUP_SCHED
Message-ID: <20261204124609.1c423198@linux.fritz.box>
In-Reply-To: <20261204102641.fTr_vKKg@linutronix.de>
References: <20261109163616.195264-1-yurand2000@gmail.com>
	<20261109163616.195264-7-yurand2000@gmail.com>
	<20261204102641.fTr_vKKg@linutronix.de>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.53; x86_64-suse-linux-gnu)
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ZR0P278CA0102.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:23::17) To PAVPR03MB8969.eurprd03.prod.outlook.com
 (2603:10a6:102:32e::7)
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
X-MS-TrafficTypeDiagnostic: PAVPR03MB8969:EE_|AM6PPF8071EDAC7:EE_
X-MS-Office365-Filtering-Correlation-Id: cde89722-35d1-4651-0845-08df51fc324e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|786006|23010399003|1800799024|10070799003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|261022105027099003|56012099006|10067099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	ovf3a6pkKoQpgvqva3zJhcTp9J7LoLu3ga6Gcesg411SweVigxq5eT06LTlmfNySU/NtZseeOE90U7HfSKqrt8/sEKuf3I22UvyOJmOC63KIx/wtbtUpEiTYdLU7r54f3qMMaNDq5+cF2eefmNQ9hp6zCgFlWhbIaF8zOrvTV+kAN4ItaQqkNuWE81vrmeMWBaUe4uBtMMO5ETnxgwJMRaJOWnT5iEcG42E2oYg2juvG7FpYmARkVMFElJ2yv+wV54sZE2+rXFEfrhpvmneaVDUpcwBLpnl2SMeoAFzIU3+GFJ+ccO2gQphZzxJThmyfkNnk0nl9AzJTzhM8m/+RBDi5o3mGTiMrOBE3OqJ+5nvvOAQAaym/yA2z4zPqdJpkU11Z+S1p5kFeqiOIAmoHxYbBovO2M8k9FGQjqCygtSijzOvy2xxN6xBfsb/yaaMOnk0GiVL846sjuAOvgZGMbHt2jMWJ3YMYXPl7JC82HoZmz18Qklf2w7BuImswqtUeS3NOXMnr23GkMQDZThaomGkjhfL7u6rO69qGuo9vkdx1GjkIB3ysrgLrDZG8yi2/L2ZoGnhePU8lLsD+sPvWX8PJU1Mkv6eWam2jYJJaeZKEsmHwwj02gmwtr07sIcooaWMZ4Q5kCTzorkkeMWXrX97sqajMEbzcq3ogRyCwWhA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAVPR03MB8969.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(786006)(23010399003)(1800799024)(10070799003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Vxcge+rLKZPIi2ZFTOQ1u6gpGMPl6WBuYZhkaLvECBglvaVCB4GPtsaT8Wve?=
 =?us-ascii?Q?UaoDLhAlVE65SuydIVuh31gYTuW1mxvoxJtEIKXjOw0Qd1KXkBt7mBe2+czi?=
 =?us-ascii?Q?9DYsGSa7imWXK7x60ad9l7BBGEr5/FyM62jtpbc+PHnoGXwFmm0QFpf/MZa4?=
 =?us-ascii?Q?k9QK5KdzkuctJz8wXRsenmOqwxlbk0jIPD70blBl7wsIOhRyyrinFyQzT6RO?=
 =?us-ascii?Q?B+5IVoosrkOpUVMkh9o9VF2t80EdigiJ3FUdps8pO8z0jh7YpNOVTu1h6flk?=
 =?us-ascii?Q?Gq8I6IL4NROvBNZPEeUXvQhLQ+G36DAK7fw7+YeXpeuuHxBdbjGiIiD9NWa6?=
 =?us-ascii?Q?YE3KcuJ66jO1WF23XO+IoGgURFW/AsOsEeBnlEtqOehRRasgsf6urHOPwSMb?=
 =?us-ascii?Q?Y+5tdkkVLw6LA0zWhXNjF0/DtpgKFsK/HOFGQOzIAicf3gmdPmhI5NmJ3fYU?=
 =?us-ascii?Q?pPCgRU7GIpI6bUw9UerHhjw5uEQH9swtbELkIbYmHiG5gwHECPgCgpGOgPMU?=
 =?us-ascii?Q?l4Sqtvrh4citCwsLNtix2sJlcFJIYjHqzDVFFGJIdiaff9ePbGwTMyQkWtcc?=
 =?us-ascii?Q?ynQtM+VP21w8deIVZRmYRXXl8dwCSaDkiYpPerescOr2la7mvRxPfF2jcffF?=
 =?us-ascii?Q?tBCOR6JHVEuOUcMp4CaHwISmHiTMFp9mRuO/qJTJEXRnj5AvJt9yS3o+xkaZ?=
 =?us-ascii?Q?oN6WiMgkgbVKdPmu69Qqxg8tVKME0Snx10vzFet2qVRrg5KF/sLVRcfSXAkt?=
 =?us-ascii?Q?o+qBduT93WQipwufnovHj0lTxYyrmTagzeJQtJCrQHJB++rtgfKdPKVPvE7y?=
 =?us-ascii?Q?E2FV0H5p9AAxBY/3uX2wWscJ4ZAr1I+pMiczn4W4cetO0aBUJ6P+cmtWVNbH?=
 =?us-ascii?Q?Vh7Mks+UrOHXNIP/N/J4kJDbSMFgr9ArrslEAYcWLTpB5qXZifTD85w7z3X+?=
 =?us-ascii?Q?Hq1ahZlyikI9ENWvLrJm/Lw98aWN0fA68fdd7xOlFlT4aRXFGuNHB7HHIV12?=
 =?us-ascii?Q?pW5UOwc0mPjOVTCXeVNsDdDUvV1ETuWAN0BuPL6qxxElCSvHdkp0TkZ0wlkr?=
 =?us-ascii?Q?eZhMhcjpanL+/Bat34R/lrqxf/Nc4UBnIOgxELblw611sWQ6a7Eeft6u1unf?=
 =?us-ascii?Q?+gK/52EStBuLr/cevPc4UTOkUXYYOhabQa89FQ8xcY7H5q1q61mjIGQeBPgW?=
 =?us-ascii?Q?7AlXKu125ex8Bo1Jofne1ILYB86aQlEIvhzzTax+VBp5pj9rJeKRVUH+bOlJ?=
 =?us-ascii?Q?oyxHFePhxfHqXyQIv1rlA8UxOkETItwEJWwH0e3GZ/4fRF/MzTT8EDH1qNQ6?=
 =?us-ascii?Q?jpG1MtpV45JZoVf+EDh4Ui+S64moEitW877c5UGUbwlmp5ymAa50so6C6LvK?=
 =?us-ascii?Q?DLtshbzRLclzVKmcDiQIw6dGTzQz5PuibzEJ25dc3cn0jcoJCy7wT5D8XJHK?=
 =?us-ascii?Q?JLTQ1aoWkIUQRv9g3RixAGFvakJFucDtx5C+hcRP1DAORVPtaL8XS8owkmXF?=
 =?us-ascii?Q?2YK+lgWelVyevkvF+Rnf1cft6DJQMN4zPwktRSM0k+4ispwoLAFqKdd7MC2G?=
 =?us-ascii?Q?8Kny9ok0Xf8uHzzbNRArde7nLC9g4ffhmqt2Bd59xhoYZOPNOGgedpfbDViu?=
 =?us-ascii?Q?y90Hcug6qnZJ2v0jXqN4wrZbpkuJmknnT4iyFbz8o11TFnFfBJfSD0uTrTFu?=
 =?us-ascii?Q?TQbyurhYKB+3KliKk3agshOcoTIIhfiu98KWLWdBXzCFU0UIOe1Tyc/f0/vi?=
 =?us-ascii?Q?qRxiOP9XTpDUTB3rm1WQOnHor5NMipdbu7aY8cWtBsTOE4xdHjKBEA2mmn5d?=
X-MS-Exchange-AntiSpam-MessageData-1: hNA0VwjBwmW7Ng==
X-OriginatorOrg: santannapisa.it
X-MS-Exchange-CrossTenant-Network-Message-Id: cde89722-35d1-4651-0845-08df51fc324e
X-MS-Exchange-CrossTenant-AuthSource: PAVPR03MB8969.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:46:12.8918
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d97360e3-138d-4b5f-956f-a646c364a01e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L/SbozSgxDzOvfGA0Wnevs8LEy5iHVs2mj7Cgm8dFhA6IAMMccWEKMsed7LRsdvtMThnrVuVCiXToC5mqTrJYFAwUWuUTB1bqSa/Ry95tOw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PPF8071EDAC7

Hi,

On Fri, 4 Dec 2026 11:26:41 +0100
Sebastian Andrzej Siewior <bigeasy@linutronix.de> wrote:

> On 2026-11-09 17:35:52 [+0100], Yuri Andriaccio wrote:
> > Disable the old RT_GROUP_SCHED scheduler. Note that this does not
> > completely remove all the RT_GROUP_SCHED functionality, just
> > unhooks it and removes most of the relevant functions. Some of the
> > RT_GROUP_SCHED functions are kept because they will be adapted for
> > the HCBS scheduling.  
> 
> What is not obvious to me, will RT_GROUP_SCHED remain after this
> series?

We started working on this patchset after looking at
Documentation/scheduler/sched-rt-group.rst, which mentions deadline
scheduling of the real-time control groups (this is what we originally
tried to do). So, the plan was to change the RT_GROUP_SCHED
implementation, but not the config option, and to stay with a
compatible interface.

Later, we were suggested to go v2-only (if I understand well), so the
original plan changed but we stayed with the RT_GROUP_SCHED config
option. If this approach is wrong, we'll change it.


			Thanks,
				Luca
