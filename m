Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540515;
	b=SBfB82mjNH1sMLX56AitSS7amdsNmPMjHQjR1E8gD01v4f5wB44QMLYwe9otwndaf5pj
	 ZVh12A/kvGLsgi/af+yn6d5hoBABiAwdxikPRAvJ/1d9TUMtR5WXXLXFcNGC5uDhHy0l2
	 dwXxKAXDGB6w64pJK9G25j+Irs9jHk95S6cLuSdttKbHYlj6DmYyS6Zrxx3IHhUFeP8gv
	 bH4I+BmKXvAmVZ9NpqioyF4qBBR2xaY/y2JhUo0gvsqwixum8NOkCe5VmNHhHlfj2s3hG
	 jvchQDyT4F6itOdWJTs1BXWNuri07/N52k5UWzfEyFVL3mrLNU+1Hm4CcLXid362G3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID;
	bh=9thy1rcHqmceQ6Z954gyXs34uhebedwxvgCnxTyz3TQ=;
	b=2fa+izRJnShf8jvvUGE4OASnYG4O/eyw1gN7GyWyiUu4D+lXW4dH1xK3aaZjtOrxeoEI
	 p9GY2UaqHlCdzHLhkMruxy4/oMR1iqoMhtBO/fDrEIV4yo/qcMhzeF1OiVtY1Yugt84WG
	 2k/Ae7eXMleEDNHVmrda7rsfBu4SOTtk7QPnm58zZmLl+FZlCnmJDbNPh5R+q1legXqpX
	 FC1maH7o5uuntWHHEaTdiT4U8ruEPirr5TJzitt/ZmBRuWsE45ohW0YBfBb1JyjJnmuNI
	 iDRP8o3Jvx5zbfR/FS4IFo95lBV61m8OgOlI0Swi5gKwKd8pcevrf4OXqL0SAT3g/pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=PMnQth+T;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b="I9ehyk/k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D56606A329
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 20:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D56606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=PMnQth+T;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=I9ehyk/k
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCWsWS3623019;
	Thu, 17 Dec 2026 20:48:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=9thy1rcHqmceQ6Z954gyXs34uhebedwxvgCnxTyz3TQ=; b=
	PMnQth+TO6kDIKt2kcsHPFKDWsdu4W4yV/DV7OPcxv34POm6XNYMlW6ggjIj+Hwt
	yAqSNsdcH0Hvw+evs8jaQjRE1xsTVQ+vR3mIswTitU/8GabDM/mJIK6Jq7+DGkaN
	zcfqkFR3eXVbDnFtTZMLAYpL/BgoKN1Wy+BrhYWNRWdzXzWEWvacYLKmxXz9mlj9
	LJgTnTI8CYBTs7ba/8Mr7X1wGYxyXD9LkHCLWDHZth7gh25jdToMg+aCvbDraDQe
	EdS/I/a+0Uwld2w7w+KAN7LKQDO4y9ljgxxTM+iJ8FGP0FXoVsVqN1rKx4Yyt+a1
	Ur/D7h8g1hf8hqY/rph5QA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu8xd1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 20:48:01 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJcgBT3072838;
	Thu, 17 Dec 2026 20:48:01 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013007.outbound.protection.outlook.com [40.93.196.7])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmnk8k2h1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 20:48:01 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jA8yXvLjFPEgeLlRtghEj4mK+I2SvoefVdvspVLI7uyC+kFxX4mxFXHpaKnykFUvtScZD6f6RKZey7INcqh3NjurYfrvk9l0joatl5Bq/u+Ighnp4xvk7q1pSCPAkqYk8UnO3kIScNDG1qdnFKLlr7OYIn9cC4U9b1lsIdvsjcSYYR56H1bdFUag7c4r797p2faOEewE5Ha3RbaGh8mtUILi/+QIQXixQNb5FjO/u5QDetOH3SrQDsFCdeRv9btvKteQXAsIcua+lfEvskvvP6GKhljDelKgYu6IytlW67xBHoI0VEo7Gh82lE5ldiCHwAKdLUMjuB+FvG788JSWLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9thy1rcHqmceQ6Z954gyXs34uhebedwxvgCnxTyz3TQ=;
 b=RGpVqEbksaof7K9x6OXgrg5SX1LdE3CSJ4KZS2TekOGYjjzClYBvK/tZOffAzRto49hTQxHMkJK40i+Y4LhEeZ7Pg9Ea7S/aWqQJd6tVbfvqZnsc6wQ9yNCN9YL5LIe2627i2IIChMb5FrQjAuTwqIfMCJZFyvLosybnvutc/WT9rPOowUqn4BJM2iLzEj3zo60zyRL50Oyv0kpEJQL69aRcsEZowSqNFsGmJ3+4N8rKfCysm3W4fQoc0q4QgSEqCysuVPs17Nt73VwT7nQ6fGs6npVevgb/rHqmCPexazDAtgN1SVDsu28y7GcLOkxuUSl3QhqqYgsb8ItRY18OjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9thy1rcHqmceQ6Z954gyXs34uhebedwxvgCnxTyz3TQ=;
 b=I9ehyk/k2gtwgpr1HfNm70UGZqCjL7+QldkVm5b/VmpcLDT4t2YOVEbc/LXP4J9gUvIUqQ4DQoHKOoP220cme/UsbrKRBhJ5cr6HfdIVSSTi/PfKf/e7khz5IXTwu1FfeyI8QfA22arcTED5ttfkmoCWgCYAIYLMsYi4zJnINOA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by IA3PR10MB8345.namprd10.prod.outlook.com (2603:10b6:208:577::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 20:47:57 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:47:57 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH v3 1/2] cgroup/cpuset: Avoid allocating masks during partition teardown
Date: Thu, 17 Dec 2026 21:47:46 +0100
Message-ID: <20261217204753.53696-1-gregory.herrero@oracle.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797540207.git.gregory.herrero@oracle.com>
References: <cover.1797322208.git.gregory.herrero@oracle.com>
 <cover.1797540207.git.gregory.herrero@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P192CA0001.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:5da::15) To IA4PR10MB8469.namprd10.prod.outlook.com
 (2603:10b6:208:561::8)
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
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|IA3PR10MB8345:EE_
X-MS-Office365-Filtering-Correlation-Id: c1d4522f-2f8b-4740-2ce6-08df5c7f07ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|261022105027099003|10067099003|261102123227099003|261009223027099003|261021123027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	dQa6ZGpuPdbj5tEnolbWkwu1FznSMthJA0XhP97qP+kUcU/ktwbIsUfg0gH2zCE5y5osirPXkHCHz3iR505fvRAM92T1UpwUZZqTwQYqXE1EZdunjPp2coRICL8SJDWIdIc7P/VT45DYU2f9j7fZSlszQKLUCHZyMys26IwTt21IfyGoLxRBgMivBpq4rn8sQWSuAXA03W8waDYeRVuoMfvwQN/3j70A8jbpbxj3izeEVQXO4vXyMk8cBAGh3Lozz9XJ2Hz0EcCg7zE6bXomkqM7IciVFnB0aassCd3sZeHDg6iEeiArIYB7Di+HqPFI14LXW9eX5HUMRuHnoMAnZGMWJxyVCAqdsxQOQoJM2WT0YnR9oJboJJulivMnpar4uKTd37et2Y2gJwi9d2PNRm8WC0vy0qG1Y6omqQL4Hkt13FPfQmzWRfQAgkvEEdRA99VH+j6mGkgTMBjnleA4H04Igdpf9cS3vs3xWSYb2txnoIik4h32LSZGJOp88TAIQm7guVH5JQwEsIouQolpc0tzOHjg2hW/1aiVbEnB4GuMCxwCNCJFmbgYtqADk6aNNMxLXy5p3zMJgFJSt/eKJ2saXnHUjusiltavg9L5rSLFXGy8KoR6NEhpdxJu1BjxwMd6Y+gFy8tRvyqk9YxTfUd+zwz0YNm3IbCdqxEVA2w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(261022105027099003)(10067099003)(261102123227099003)(261009223027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ztYcFky/8XdUE8gJ9r0BiyA5IG3yXifWyPZ1XfB/GaYLOJq31kOk5i6l/LbV?=
 =?us-ascii?Q?TX1NM/E+nsvmD87tYTJuVkaknGeNrOlzwfLcvTQiHZv99PDYAfs7NarPlpvT?=
 =?us-ascii?Q?6XGDObusgBAj/w9mAI6rKIPi8JxMibO6sFqVrek+cL8a9WBB4b1VsxbuiwK/?=
 =?us-ascii?Q?ih708E8Ar2LwsLymsAfx9ZUvYtu6i9p4kQMsMRiSXVsuBc5Fl0qMZTi9Uchl?=
 =?us-ascii?Q?/bz3K10hcyesPHrVA2iRdMVnWSHvxkruw15KQQ1VQQxIE2YJFIN5fGlcpyve?=
 =?us-ascii?Q?anjKYMbykaxi5NMbo0Us2UYDJ+cKe9nvOxWHA+KsKvN1OFD0B4DPSMLQVLw2?=
 =?us-ascii?Q?L1LKOKKBk1sE+AO63p6lw9xr984+NJWuFWPhR5neNuCskKP56xFpjGqtAnwB?=
 =?us-ascii?Q?bYiC57qxs+/gMtkuw4E7ClzW1uoj7QAoxL1Xu/SF3RagZ6vXMZFrNOfPgOW1?=
 =?us-ascii?Q?TBwApXSseCJNJVNDJl2A5CjNHfFiSBbjel/ZVAlFGZ41SIdGu5U0N3/lZyGL?=
 =?us-ascii?Q?/kHDUkzGCvLEvHLRAqZosIC/Xf1wTGoOWbGOZwRkZ21CDE51gk0ikG2zWtqt?=
 =?us-ascii?Q?28VKoLGT/TtGgZ49YsG6NltW3O4p+c7IzxJ4Qjn79vnqs7IGzEqRFzsZR0jx?=
 =?us-ascii?Q?DNAYi2bD2s4Vw/olvnHCo/M38A+PiHSspnvBIK8Ay4TS3Zn01gFHPs2Xjih4?=
 =?us-ascii?Q?aIN7E55kBrevYzFvAyJcqjuLS7EHY8NIsORAZnXUGKU95RrozNNlbZUZalOo?=
 =?us-ascii?Q?Q8rBSMsrl8Tmf46TUEMvoTXj3Tfza2aBQASij7t/vPemb9YO8XvJ2/cjEy0l?=
 =?us-ascii?Q?la6mxlExB0aYujBHMbtRGWEeNJuf1Lc7qqVKdAMTXh0Vt0ikeeqUC5n8BhYX?=
 =?us-ascii?Q?WRlYN0ITKuR7JhIDrxzCd9HfMJHjCRnP/Cxlcp5kiN0MtYTFknL7DNUprArH?=
 =?us-ascii?Q?iE11EcKiJCR4bAo90c7ailOdMp8u7DkFsHZECYkSueo4jgWj+vB0gw/ILQ2M?=
 =?us-ascii?Q?I7i+iWUmUVgYYs82XldKaQQAK1Ep1eNYgVYzlBhqUeLSbwh/rO66w+Dtjzj7?=
 =?us-ascii?Q?KfVV2mBM1pNJ6Eq3SaQZyP8zxl859FBwt4rsi0vY950CXm1FxGIY6kfYJOdR?=
 =?us-ascii?Q?1yxDjrOjWmtlGlT7bEmFLwq2zHCy/pOtf8VgermwYQFCpo+Tdk/rTmzeC96g?=
 =?us-ascii?Q?eKvdCZfo4s+prpcV06a8pJsQDkMrysPtjT/aFbJlvriOBVEofhQWYgvH/xG7?=
 =?us-ascii?Q?0uZhnjdPCk2WkxY0RWWdk24AIUlGpBa0BY+0S/z+B7/E/Yvs826hA13lA6wx?=
 =?us-ascii?Q?k9lQNZpVeNYlQBAw1XtRg1G0SIv7LYiJCsp/U/pWzEmU8+jg3rjiO7LLlWuH?=
 =?us-ascii?Q?lyyjmI+TcALu8EBtZoklowkgKbLeNja6NXOmQsXjBeIpppGxL6Om0E/6axMB?=
 =?us-ascii?Q?xA1zMX9l4UaCJwgrC4dEbItOMLFml2GjthlwpDtEVUvKPXLpgWx29aDQAtPv?=
 =?us-ascii?Q?leROINSmoAxwF1wJVTlu/AX+O2rpzOS1uAe3yi9eqv9g/EASQ+qicveNh+K6?=
 =?us-ascii?Q?7cAF7UDxqZf9DM74kAr8Tzn6MwHh+jZxzUUVmxCrUEFvMNJqppobVR628U8A?=
 =?us-ascii?Q?Afc3+gsla7Z7F08IuiI7oIxPnawEEpZE+JXWrH8pe4d3Wcxbp2ynfAk1UmYI?=
 =?us-ascii?Q?ymXvmd6n7Aqx3898utZ/52D/QlPyELpMoSqrnKtTrgPNUOoFCiFMMnQX7w17?=
 =?us-ascii?Q?NZDxp4IQFFILO57WR5qliV93AvMj6Nc=3D?=
X-Exchange-RoutingPolicyChecked:
	IrRSD+VoH1l9oXD4q+N9cxu0yLg9QirSFr8Xhq+2mva9sz27i7TW6GgJVsPtfWLnVrdChqahwmOEcoRkLbMb/4kM2j6tA/9qaw6U6Y+u778uODtgBhiEArYDOhBBSQ9WJ8/igZ5WkM1ZRPfU+w35nAlsfsf5Bx5Pq4qU7srvyBIMJol280YHz6XgfAyI9dEED28X7Z3+GKNhH80CXF5cQtTdU4tSnokAB7/0OF2nDHCOA2jGNgzsKf0Ggp0XtOUzKGl3HzFWIjNeS3CLaVK18dGBKPwy3JlpNG+ypm+OgE98f+sclLYlyjbVlUfBhDR2PigluU+qqBkwSrFsezjP5g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	u5ylW5ECxGrQDerLXbw2kBlhzDd7jE9Dogoyidn8I9NomIPyPjM0TlIrvjpl/LyZ+XBpSdlnNEZq7aXdC7B8xa76Nwor6MhOezBOI+f6XD0/7p8O8n7zfVq4hjpYBovG4Egk0oT6ULlLebe2WxDYG5R79zq0F1H/JqyYpIrY0xR1P9oY6iqSQIfZa3ZwTgEDIGHWeSlAb7M3flis3BZfour8clDMqjhWMps1s/aD+V15ubPOe7ZyyxtCfLvcqIXM2CA+hRgHouVEsIdj2iQqQI040eelHCNgG0TiyFbiRaiNdAU+kuYQ3a4e1vJsC7KUm0Y3APIIOJMAmzjoAH0lPZeXt+3/xiapxNH5RH4OQRvawSm1VDRx430n9+IhhKBVBIyLQrroYXJG9LB9ONfoXa2xCs34KE5EDWGiYVI5w3Y/rAJm7d2hD6g4A9YKOVFKiGuNesE8rMBLam3Y8NT8gzbIA2u6NaEy0UYK+SFE+QkeXv8DeigmgdWOhbxkvjBiWHwGS9Q4dM5omIu2O1sm1IfFhNmA5doCpkJk4eEi+TpjmnoO1Kz+L/wBAdJG/vGMXTdmAnpzunhblE7/gOiUPb01jffQ6k1lkpMD7BzH3CM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1d4522f-2f8b-4740-2ce6-08df5c7f07ed
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:47:57.5625
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4pnHe0Q9e0o0SxHjhrr71Dlke+92NqAc474+CYot0sE4dra5aXkTI7773hkPK3Vwy/hOqVOBS7p5qC1GPbcE8472H1ZJ2d8sDpXo6ebNG6E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8345
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 mlxlogscore=999 lowpriorityscore=0 suspectscore=0 malwarescore=0
 mlxscore=0 phishscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612170082
X-Proofpoint-ORIG-GUID: y4T9bX2rtU3d1CMboYsk835JG4NqXxZ_
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b244a81 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=yPCof4ZbAAAA:8 a=WnRm-Na99LwZi2WQxt0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX5XUADFAmNeGr
 XqFGI67jMElrIvnGK+2Y6/p8S8wkRuDoGaOEVUPmvpocNcz/VQtrpmHIPhyDgj6jzHy/lsWbnSJ
 p7kDi4ibccenxwoBcMjTV2adhLDiOWGkzrvIIUcsUyg7LzZvrHVk3c4UUPNkHzg8K2gRhMx0OnK
 CPRRLE1iu6Zo361+u98HTFo7fEZEu8aaNV+0gT0sANt2Kc59IlBF9GaSaeRs6U9sPZ0qzTuCMRk
 H5Qp45aF+J04n9klTvo09XPDrmbmBt9AlHhb1C7qmFxjAmbq3uk/ldKh4EL/i8xU4zfwYLBy741
 i98gOn5UWAeVtYgnXMLgImvSRJqN3aUWOGhdMOpDf43JV1J2x2rlIRjvVJfUyKCXmioHhwnfaP9
 BEX0tqtjg7a+kV+0++Znl6lVQnDPST4xSYfNHQy2B29YnxpR5w9KUXUL6JXj7c3QxGsX/pPEsQ4
 OwhjhLlKouIzvgOIA8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX+DVrRdLuqDpo
 3jD5w/bj1LhL28lFd9A3o+zN/032dC2s1/3FH3B2Wv1EdKSS9bW96FFnWg1YS0cVHEt87I3AYdW
 rL8Y6YlETXeOLdq8w3bBUS+eJ68P8XLXDJcTw2JZt3X+xosyrI1o
X-Proofpoint-GUID: y4T9bX2rtU3d1CMboYsk835JG4NqXxZ_

From: Gregory Herrero <gregory.herrero@oracle.com>

Commit ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
added a partition reset to cpuset_css_offline() through
update_prstate(). If allocating its scratch cpumasks fails, the reset
returns without releasing the partition's exclusive CPUs. The offline
callback ignores the error.

Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
partition and dying one") moved the reset to cpuset_css_killed(),
which also ignores the error. With failslab targeting the first
scratch allocation, rmdir() succeeds but the parent's effective CPU
mask still excludes the removed partition's CPU.

Allocate the scratch masks once in cpuset_init() using alloc_tmpmasks().
Reuse them under cpuset_mutex and clear them before each use. With the
allocation out of the reset path, make update_prstate() return void.
Partition state errors are still reported through prs_err.

OpenAI Codex assisted with the patch, changelog and failslab test.
Sashiko suggested using alloc_tmpmasks() at boot and returning void.

Fixes: ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
---
 kernel/cgroup/cpuset.c | 42 ++++++++++++++++++++++++------------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 089f22e4a71a..3396aaba7e30 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -225,6 +225,9 @@ struct tmpmasks {
 	cpumask_var_t new_cpus;		/* For update_cpumasks_hier() */
 };
 
+/* Scratch masks for update_prstate(), protected by cpuset_mutex. */
+static struct tmpmasks partition_tmpmasks;
+
 void inc_dl_tasks_cs(struct task_struct *p)
 {
 	struct cpuset *cs = task_cs(p);
@@ -2936,21 +2939,22 @@ bool current_cpuset_is_being_rebound(void)
  * update_prstate - update partition_root_state
  * @cs: the cpuset to update
  * @new_prs: new partition root state
- * Return: 0 if successful, != 0 if error
  *
  * Call with cpuset_mutex held.
  */
-static int update_prstate(struct cpuset *cs, int new_prs)
+static void update_prstate(struct cpuset *cs, int new_prs)
 {
+	struct tmpmasks *tmp = &partition_tmpmasks;
 	int err = PERR_NONE, old_prs = cs->partition_root_state;
 	struct cpuset *parent = parent_cs(cs);
-	struct tmpmasks tmpmask;
 	int parent_prs = parent->partition_root_state;
 	bool isolcpus_updated = false;
 	bool disable_partition = false;
 
+	lockdep_assert_held(&cpuset_mutex);
+
 	if (old_prs == new_prs)
-		return 0;
+		return;
 
 	/*
 	 * Treat a previously invalid partition root as if it is a "member".
@@ -2958,8 +2962,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	if (new_prs && is_partition_invalid(cs))
 		old_prs = PRS_MEMBER;
 
-	if (alloc_tmpmasks(&tmpmask))
-		return -ENOMEM;
+	cpumask_clear(tmp->new_cpus);
+	cpumask_clear(tmp->addmask);
+	cpumask_clear(tmp->delmask);
 
 	if (!old_prs) {
 		/*
@@ -2999,9 +3004,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 				err = PERR_ISOPARENT;
 				goto out;
 			}
-			err = update_parent_effective_cpumask(cs, cmd, NULL, &tmpmask);
+			err = update_parent_effective_cpumask(cs, cmd, NULL, tmp);
 		} else {
-			err = remote_partition_enable(cs, new_prs, &tmpmask);
+			err = remote_partition_enable(cs, new_prs, tmp);
 		}
 	} else if (old_prs && new_prs) {
 		int parent_prs = is_remote_partition(cs)
@@ -3031,12 +3036,12 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 			 * invalidated in update_cpumasks_hier().
 			 */
 			isolcpus_updated = true;
-			cpumask_copy(tmpmask.new_cpus, cs->effective_xcpus);
+			cpumask_copy(tmp->new_cpus, cs->effective_xcpus);
 			rcu_read_lock();
 			cpuset_for_each_child(child, css, cs) {
 				if (!is_partition_valid(child))
 					continue;
-				cpumask_andnot(tmpmask.new_cpus, tmpmask.new_cpus,
+				cpumask_andnot(tmp->new_cpus, tmp->new_cpus,
 					       child->effective_xcpus);
 			}
 			rcu_read_unlock();
@@ -3051,10 +3056,10 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 
 	if (disable_partition) {
 		if (is_remote_partition(cs))
-			remote_partition_disable(cs, &tmpmask);
+			remote_partition_disable(cs, tmp);
 		else
 			update_parent_effective_cpumask(cs, partcmd_disable,
-							NULL, &tmpmask);
+							NULL, tmp);
 
 		/*
 		 * Invalidation of child partitions will be done in
@@ -3074,11 +3079,11 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	if (!is_partition_valid(cs))
 		reset_partition_data(cs);
 	else if (isolcpus_updated)
-		isolated_cpus_update(new_prs, tmpmask.new_cpus);
+		isolated_cpus_update(new_prs, tmp->new_cpus);
 	spin_unlock_irq(&callback_lock);
 
 	/* Force update if partition is disabled & update effective_xcpus */
-	update_cpumasks_hier(cs, &tmpmask, disable_partition);
+	update_cpumasks_hier(cs, tmp, disable_partition);
 
 	/* A newly created partition must have effective_xcpus set */
 	WARN_ON_ONCE(!old_prs && (new_prs > 0)
@@ -3088,8 +3093,6 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	update_partition_sd_lb(cs, old_prs);
 
 	notify_partition_change(cs, old_prs);
-	free_tmpmasks(&tmpmask);
-	return 0;
 }
 
 /*
@@ -3582,8 +3585,10 @@ static ssize_t cpuset_partition_write(struct kernfs_open_file *of, char *buf,
 	cpus_read_lock();
 	wait_attach_done_lock();
 
-	if (is_cpuset_online(cs))
-		retval = update_prstate(cs, val);
+	if (is_cpuset_online(cs)) {
+		update_prstate(cs, val);
+		retval = 0;
+	}
 	cpuset_update_sd_hk_unlock();
 	return retval ?: nbytes;
 }
@@ -3923,6 +3928,7 @@ int __init cpuset_init(void)
 	BUG_ON(!zalloc_cpumask_var(&subpartitions_cpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&isolated_cpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&isolated_hk_cpus, GFP_KERNEL));
+	BUG_ON(alloc_tmpmasks(&partition_tmpmasks));
 
 	cpumask_setall(top_cpuset.cpus_allowed);
 	nodes_setall(top_cpuset.mems_allowed);
-- 
2.56.1

