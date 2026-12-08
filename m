Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796702676;
	b=ty9denprhzyJIIkappCPystxCd5rAvjVab6YU9TGf//pHkf90KbGe2mbZ10NZSMNdJJv
	 0LE/6nrrQbuPooeHlJL2lk+56TNiFy7cmmZCAvqzo2dNyDTCXP0OltJVPDyPikmyTbvw8
	 99IdZwhedLP3JSFoziK1PE6SOjXI6xvaX+YvRYStq9EbCICEQYZPUaqMKCkekIvRQYP0S
	 pxXoaYHHfr7jInw3mneTXq/yUsYM4ybuhyNaHGx1RmxYGBi1h10gGByAx6YkaeUY+Gq75
	 3ttw6U3tlPz54xnJqwrP2n4/79i89Xs1nj51wIsRonOwv2V7rloOs3cpC4cgf4oDWvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702676;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=c7CA0vOlZ5BXfE3vZFjFAmZbMYt3aSIMejzZF0T+HZA=;
	b=g8fzkQlke1CNmpsTED4cnwCzNdRjj/5qoy5eC2WQmIOC44qcMLuOH2EYJ3vF4GES/wxC
	 ZuG6Vl3Hz/V75/MTMMPAX2JEiWKQmaNzveFC/TwAxIHjjKb3lL355pzeLSphX6VGPDUXT
	 ZQZuwkTbzf+yhKzcDpiyUnGeLmXy7WND9dLt+0uKACaC36EKJ4qkRAR7/beKGNvokLjVu
	 W784JtQJmSCjv8viBmg4S4F8Pwt2+5B/gDx3j1qdpMBIBn0ge8m24FJ0S0x0eXkrZd/Gv
	 8zei+FL3Rh5kUoalkaaArtdViItVrbmJoi/2ikJDFw0ZQNYH0z5cH44KfO5JZ0/T/uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eGBLerzg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.21
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011021.outbound.protection.outlook.com [52.101.57.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504CC606A31D;
	Tue,  8 Dec 2026 04:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 504CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eGBLerzg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kYhryJLTbz6GTgs6S/6/jxkrEn6b7vqIonPsKc6m/JiITP+RPwqNYtF9FO5TuxloSjDDMkB9k8L04HVSyRmIsOHEaZ0khUhVEA+0N7BNqMl/rIF+Ps+tod0HEs29kY0pFxBZevT7Dr7NYHcWowlkx2SvEb5dYY62UI9uKcaI5lN4jTJV2T462ss5d6lCM9ZCdQsuC9Eg4z0eSjBSgmOupLJ8yB/4OTriUryDcSTBCDx2Z7R4QuJN3e2rJZD/ywZCIxtEbr1CxrJwMAEso9o5c5T1AzcP/wJH1zxZ1cvINVXz5UBDW67S4+eAfKuQCVYFpzMRjI/IXKZfxCTjJOt9MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c7CA0vOlZ5BXfE3vZFjFAmZbMYt3aSIMejzZF0T+HZA=;
 b=m964LZVx23Mj+pTlVmlt4Asc9LcYAMKs2h7qMfLcZzWJV5kI8dLAMUvei19m/jIp1fTrldOufh4ISgmUTbVXYSOiFOwDmR07A91ZgF9j6nJQQyOQVaOm1eh1lq47PwngJdFV01SnvMnCnj1xwZiwNkQAJUbIxu1VMJc4yVVl2jR1ez9SivpPU9C9Skv4zRemRnbrIhAURmH+VniCN+M6VcUYRrDEspYKtBPkbqq3If5B5GgBFf3gnpXZYAXcKyJ9oZm3BDOG2Ujf8/odCmf5x1g5mmCdp+mWc5t6Swnigm7LtLiY7YZwXuqpmhGheziG3Mg7/k/oRoYbID7XBPF/dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=infradead.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c7CA0vOlZ5BXfE3vZFjFAmZbMYt3aSIMejzZF0T+HZA=;
 b=eGBLerzgvmjpW8FV4LxVz2XpqnWZKlPhEcu2Tr7hvIeYIZcSfu96rQSIjaqJVHZD0lyQEW2g6mFv2fFnjn59shz44T0OaF6TuhTXmx/LqcjUTLcXd+nDzi/MadEgYkfuOJFi8O8eoMgz8t3YvHyIXr5wlvP+iJgmIEdLx1ZhEr0=
Received: from CY5PR04CA0002.namprd04.prod.outlook.com (2603:10b6:930:1e::14)
 by SAAPR12MB370563.namprd12.prod.outlook.com (2603:10b6:802:303::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 04:04:31 +0000
Received: from CY5PEPF00000E74.namprd02.prod.outlook.com
 (2603:10b6:930:1e:cafe::95) by CY5PR04CA0002.outlook.office365.com
 (2603:10b6:930:1e::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 04:04:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY5PEPF00000E74.mail.protection.outlook.com (10.167.247.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 04:04:30 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 22:04:30 -0600
Received: from [10.136.32.174] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 22:04:24 -0600
Message-ID: <62eceff0-a653-4511-b87a-6df547c78ef5@amd.com>
Date: Tue, 8 Dec 2026 09:34:23 +0530
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] core scheduling latency with idle load
To: Peter Zijlstra <peterz@infradead.org>, Thorsten Leemhuis
	<regressions@leemhuis.info>
CC: Mihail Mihov <mihovmihailp@gmail.com>, <mingo@kernel.org>,
	<longman@redhat.com>, <chenridong@huaweicloud.com>, <juri.lelli@redhat.com>,
	<vincent.guittot@linaro.org>, <dietmar.eggemann@arm.com>,
	<rostedt@goodmis.org>, <bsegall@google.com>, <mgorman@suse.de>,
	<vschneid@redhat.com>, <tj@kernel.org>, <hannes@cmpxchg.org>,
	<mkoutny@suse.com>, <cgroups@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <jstultz@google.com>, <qyousef@layalina.io>,
	<regressions@lists.linux.dev>
References: <20260605105513.354837583@infradead.org>
 <20260605124052.227463677@infradead.org> <avt_mdiPQ5gwAisa@lima-fedora>
 <add0d6ee-c28d-4274-b8d1-58638abac47a@amd.com>
 <741c53b8-b0bf-4d5f-9cbf-3a94fd5b6abe@leemhuis.info>
 <20261207144704.GR2668564@noisy.programming.kicks-ass.net>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20261207144704.GR2668564@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E74:EE_|SAAPR12MB370563:EE_
X-MS-Office365-Filtering-Correlation-Id: f3330f8b-6623-4d7a-e5bd-08df54e05c5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|7416014|1800799024|36860700016|30052699003|4143699003|11063799006|261009221727099003|261009223027099003|261009220027099003|261009221227099003|261009223327099003|261021121427099003|261021123027099003|13003099007|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	E6GYV74D4iHVi5HCClqHveWNgsoZmIGJ/ljzVKDJZMDRjjKn9XN6+0SZhJrOSRAexEtt4JG57an4Q9qqIm9ZmHOElH8iDPsXqE4qqf4wwtzJtIudT6ZrMGrrGexEV8aiEQFLriN5kC8BLsEg9+h7pQFoxVzrJNhWz5f1NXNWx2Kboq6s/Jb5cgez1chC9OYKHHvkRn3wjQ/1GNw7yKfJlSLJs8VS1IGQ+wCbUPvuXBZfcIG54W/mDQESd/UYRpBb+FThvmkC9drx1Ofi5oaW56VTrbUPE/ZN6hnpJ+Xf8sXynw4RklE2r4VcEeWnv+9j5Xu42RnDdgnNImcnEzdBnvZJgBK+zcSBxBHb63GsO/Xqyl1w/KvC+wFAAOPaXJvQeu551mDv8TMz8hGFg9xtQxeCi0qnG40hJusK942LX2/g0MW49wbYC7X6nS9szHMSHxurpeNZqLt1vGFMKxTh4h5brGWma8TltK0lfXlVofZogINI/wrbr7gBAok3R+a4MfPv0FTe+mVGeHQwhtpCgURGT4OHT896LTGBxz79Q0ye2qu8Ycaf07sbSxcD0h0jwZdqJXLEuAp2nu86zkSfrA980vX00POg9b0cI84OrKBjNhxvJXPt/Cku0K9JRycjBF2eZof6kWevh0Wp2gMs7KtGDE8cl20QBQ66+D9o9xI=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(7416014)(1800799024)(36860700016)(30052699003)(4143699003)(11063799006)(261009221727099003)(261009223027099003)(261009220027099003)(261009221227099003)(261009223327099003)(261021121427099003)(261021123027099003)(13003099007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LviXyBMailMid65PvX/ZCiTD62swZ6JAzPA9jMaKEHKlT9cfihCQDL9a2D77eqEjFElv/N/zY6Fuiczh4GrZGf7CYsYupfd+IGmpmRQf8j24OXOYz/i1pJyHOLvVpOJjrDO1SvlHaRRcaSOYIrDB1lh+9ny8rJhcNv6/hbGKZQBZ8FoP9ZAsADMA8fyU8eroc9XlGcQQVn5xinpc28FxBubzOsLC3F3r+Kz1QlLfe4YRTtnh7+jkRSPg+Jrg+L7l/0CllmQVxdKq+FNCu0NH0zmrUcxQNqE77a3qxrwr6kPYjTsWD0pG7/a9ZjiOgTwH47/lyq/MITx65cGPtDgfvGdQ9hF/ttguhXuXilEG0/Fb8TMdiOhPzIMIbv8ncZgHKF1k/iGfieOnp9AzwVXHTCqZBN/u6Pmctmw/XM1H9FX+p5lonAPVvB+njzVadaRS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:04:30.7972
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f3330f8b-6623-4d7a-e5bd-08df54e05c5c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E74.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR12MB370563

Hello folks,

On 12/7/2026 8:17 PM, Peter Zijlstra wrote:
> On Mon, Dec 07, 2026 at 01:14:21PM +0100, Thorsten Leemhuis wrote:
>> On 11/17/26 11:22, K Prateek Nayak wrote:
>>> On 11/17/2026 3:52 AM, Mihail Mihov wrote:
>>>> On Fri, Jun 05, 2026 at 02:40:20PM +0200, Peter Zijlstra wrote:
>>>>> @@ -14893,30 +14803,8 @@ bool cfs_prio_less(const struct task_str
>>>> [...]
>>>>> -     se_fi_update(sea, rq->core->core_forceidle_seq, in_fi);
>>>>> -     se_fi_update(seb, rq->core->core_forceidle_seq, in_fi);
>>>>
>>>> In case it helps: adding these two calls back on v7.3.4 brought the
>>>> cookie p99 back to 55 us.
>>>
>>> I can confirm I see skipped cfs_rq->zero_vruntime_fi updates for root from
>>> cfs_prio_less() which would have previously bumped up the zero_vruntime_fi
>>> at common ancestor.
>>>
>>>> I don't know whether that is the right thing
>>>> to do, only that it changes this result.
>>>
>>> It might be since cfs_prio_less() would have compared the zero_vruntime_fi
>>> at common ancestor but now, everything is driven at root cfs_rq.
>>>
>>> That said, perhaps se_fi_update() could itself be optimized now with
>>> flattened pick. Could you try below changes a try:
>>>
>>>   (Prepared on top of v7.4-rc3; Lightly tested)
>>
>> Prateek, Mihail: was this ever applied or solved in a different way? I
>> nopticed that there were changes that address bugs in the culprit for
>> this regression, but from a quick look they look different. Ciao, Thorsten
> 
> It has not; Prateek, can you write a proper Changelog to go with it?

Sorry for the delay! Here is a patch based on tip:sched/urgent. It has
been running fine for a couple of hours now with a sched-messaging
coresched stress running in background alongside normal activity.

---
From: K Prateek Nayak <kprateek.nayak@amd.com>
Date: Tue, 8 Dec 2026 02:50:44 +0000
Subject: [PATCH] sched/core: Use root cfs_rq to track zero_vruntime_fi for
 core-wide pick

Prior to the introduction of flat cgroup pick, each cfs_rq with queued
entity used to track the zero_vruntime at the force idle sequence. This
information at common cgroup ancestor was used to select core-wide pick
amongst the fair tasks.

With flattened pick, all the vruntime tracking is done exclusively at
the root cfs_rq which should be the only entity tracking the
zero_vruntime_fi to drive preemption / core-wide pick.

Rename se_fi_update() to cfs_rq_fi_update() which now updates the
rq->cfs.zero_vruntime_fi. Rest of the core-wide pick already uses
rq->cfs for all the decisions.

During the conversion to flattened pick, the zero_vruntime_fi update in
cfs_prio_less() was lost. Re-introduce it since cfs_prio_less() can be
called during from task enqueue path when a new task is queued onto the
rbtree via:

  rb_sched_core_less()
    __sched_core_less()
      prio_less()
        __prio_less()
          cfs_prio_less()

The first enqueue to an idle CPU must ensure the zero_vruntime_fi is
reflected correctly in case the wakeup / migration doesn't preempt the
core-wide pick readily.

Following are tail latency results from cyclictest with these changes:

o i7-1185G7 (4C/8T) (PREEMPT_LAZY, HZ=300) credits to Mihail:

  kernel              no cookie  cookie
  v7.4-rc3            53         3290
  v7.4-rc3 + patch    53         54

o 4th Generation AMD EPYC (PREEMPT_LAZY, HZ=250, HRTICK):

  kernel              no cookie cookie
  v7.4-rc6            63        3160
  v7.4-rc6 + patch    63        64

Fixes: 85570f10a4c6 ("sched/eevdf: Move to a single runqueue")
Closes: https://lore.kernel.org/lkml/avt_mdiPQ5gwAisa@lima-fedora/
Debugged-by: Mihail Mihov <mihovmihailp@gmail.com>
Tested-by: Mihail Mihov <mihovmihailp@gmail.com>
Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 kernel/sched/fair.c | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index becbf92bb805..be1d29ad39be 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -15274,30 +15274,21 @@ static inline void task_tick_core(struct rq *rq, struct task_struct *curr)
 /*
  * se_fi_update - Update the cfs_rq->zero_vruntime_fi in a CFS hierarchy if needed.
  */
-static void se_fi_update(const struct sched_entity *se, unsigned int fi_seq,
-			 bool forceidle)
+static void cfs_rq_fi_update(struct cfs_rq *cfs_rq, unsigned int fi_seq, bool forceidle)
 {
-	for_each_sched_entity(se) {
-		struct cfs_rq *cfs_rq = cfs_rq_of(se);
-
-		if (forceidle) {
-			if (cfs_rq->forceidle_seq == fi_seq)
-				break;
-			cfs_rq->forceidle_seq = fi_seq;
-		}
+	if (forceidle && cfs_rq->forceidle_seq == fi_seq)
+		return;
 
-		cfs_rq->zero_vruntime_fi = cfs_rq->zero_vruntime;
-	}
+	cfs_rq->forceidle_seq = fi_seq;
+	cfs_rq->zero_vruntime_fi = cfs_rq->zero_vruntime;
 }
 
 void task_vruntime_update(struct rq *rq, struct task_struct *p, bool in_fi)
 {
-	struct sched_entity *se = &p->se;
-
 	if (p->sched_class != &fair_sched_class)
 		return;
 
-	se_fi_update(se, rq->core->core_forceidle_seq, in_fi);
+	cfs_rq_fi_update(&rq->cfs, rq->core->core_forceidle_seq, in_fi);
 }
 
 bool cfs_prio_less(const struct task_struct *a, const struct task_struct *b,
@@ -15315,6 +15306,9 @@ bool cfs_prio_less(const struct task_struct *a, const struct task_struct *b,
 	cfs_rqa = &task_rq(a)->cfs;
 	cfs_rqb = &task_rq(b)->cfs;
 
+	cfs_rq_fi_update(cfs_rqa, rq->core->core_forceidle_seq, in_fi);
+	cfs_rq_fi_update(cfs_rqb, rq->core->core_forceidle_seq, in_fi);
+
 	/*
 	 * Find delta after normalizing se's vruntime with its cfs_rq's
 	 * zero_vruntime_fi, which would have been updated in prior calls

base-commit: c8d7d8951baad1e88a285148ced25a6173a70c00
-- 
Thanks and Regards,
Prateek

