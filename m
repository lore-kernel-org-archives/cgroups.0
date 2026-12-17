Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540518;
	b=iYOq7UmJFNxwCtkyk1a6BwulgZAWE8qDl98SF44EpwdRvciWkmtY2EyPCykz8iDy7rKK
	 a9EXDkzEbQjgUjypGzFhDfzSPni0HzdJIl/9DLJkRX1CBSawwzhsaHuXCfsXxQ3YU4d6f
	 RmiISeVLqKDqWF3xMnX2NSET60xcO2ro69jSXpTKyavS3zkSx6ocTknRSVWYxIa/bLODH
	 q1z9p+l3XGZCU/E560S3tW03EApOJiHhys8qqfB3KGeKHqUJ2rHmwx01fXChdiU+y8HyU
	 RzfOJOSeik9ilVxw5EjB4j+s6hQSAnvgdK/IQnMogD9/+zUBm5nuZAn1BPlUzUvH5MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540518;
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
	bh=TkTNdrvN7rA3MkLh6btnSXc1mWxPccWJaYf9uv6TWho=;
	b=JCD2RQgTronGJwXvh8Oby00kK2ifvzE7Q3/Sy+IcMWS1M+Nfqkt9sNrFxSEm2qXOQrjI
	 VIEhEkha6+AQSQ6OT0Qx/hX0wYK82aKtl/yZOclyb8U3tU4qfOq8XNJMgMqPqA0V185+F
	 n74LtGxXHpwrf9FA2fxsj2+6WPpi5OxNHu7NaxAqg20D2slM4oVzlN4U5aaClihTNpKvE
	 q7rerFy0Wn3mqi7/hu3HMOKYUMgHy/jkNvYmLSzF0CK3q2GRhdg/nDnkYfd+DvsvBpfVW
	 rF60HfhgdjOcfmTBPaup3Yuszk7Kan/K7SNvKi82sxLVghUMv8zl0lWZ+PjMDpCvj/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ZhhNjty1;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=cgG4Ck7h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36172606A33B
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 20:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36172606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ZhhNjty1;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=cgG4Ck7h
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCWtY53623022;
	Thu, 17 Dec 2026 20:48:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=TkTNdrvN7rA3MkLh6btnSXc1mWxPccWJaYf9uv6TWho=; b=
	ZhhNjty1GuvvLczOqWrWOHs+qM8DsuzaY8rqYc54AQ2GA9sZ7lM+AG7zNZvaH1w+
	U9gxVPxK/MGRbRtG5IBfwkI2qsWxBY5+EuJ7vaib0aP3ByqLegltGhDx1h1G1sg+
	8tER3olMmiDmtAgWgEXJwGO3MP2a80ywt93N2QIMcfQvrsVV2uTsXZpWMtAkj2Oh
	TPtc2RAMyWZ/g95uAz/0VNbSPfIxsS6tSRwo94d8hpNuKOhp9/hWbMgxf2kv997V
	nlnbn+Zr/d7AdN07TW/8th1hnWf30p8h8QG9rtj6y11kMYPInNWyjZfqOCsLiAHr
	D2ylSz7oEFDEK0yiuLfEHg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu8xd0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 20:48:01 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJgNla1907528;
	Thu, 17 Dec 2026 20:48:00 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013063.outbound.protection.outlook.com [40.93.196.63])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmp4phx5b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 20:48:00 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lro0tNTQdR49uGWAL6TVsrRJPOAfvZYtAL+MEdTQ9Y12d9N7NyR4i4Uyxm8gp2xOZGXo/wwp3qLI1a4I2Zr9kna2VywzJC6A6ts4Ij3Gqoht1aw6+eZgWZyOjiP53jljvJ6K8hsEDsO9oGPhi4U3YMsFFxefOB++J2NdvS17lSbmOOODoQ+lmJ5mpEMkqufM1AFS3vzx75QU1aTk2Yx36xnq01yxojOTHaf/9EeULTl9HrZifFbR2nSRwLR2/zPLM0HOtedRJPUMMzU4EHHScKqUGhfPNIxLDvPGulR9CYNwbzQWdzA2rl2UGYP9bwyW5Vfd78AE6bM1Am9wuMnjNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TkTNdrvN7rA3MkLh6btnSXc1mWxPccWJaYf9uv6TWho=;
 b=QsSgn99cu8BMK6uREylIwaLJb9BM/njxGEer1evS/iRwq2hqSH1i8HrMvstxyB/VNaywSsArXudgm2YRkpd573oRAbkuqTX0ok5UEu+w0vRbUovgSYnyP7PxWwSWNxUea55RPNEy3EUvEyAlcadqR0mmQ9U3dFWH9wFZJqODt0/7dqdwF1BzvKZyKGdLquHj1LlL/T4XR9zmBtHJvQPc0t0/C0io9pUKIJ/aUZg1QqafFYykgdb15z8efyzwIbQ9C2/uisBfLqM409xkjdraLRVY6l9lp9ObWFWf1GQ9o/1soAF6J14XxaWUtJkOlVYrRwVjf1882MOkFsPVR9ttVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TkTNdrvN7rA3MkLh6btnSXc1mWxPccWJaYf9uv6TWho=;
 b=cgG4Ck7hj1B9pEz0rZ7omtBdVNIojlQhKUI8o6yUfNylZcw6iciHq3mQHHRlFWLlgvy2yeQMbqNG5HS+A0sAJSDvZhGvDLZjdTB7MIp8SKQE6canr8zOmNNxbtSY5gBAL5lwhTyPjGwBD6L1H7FQDNVQarKMD6vVwlj1ZemISqY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by IA3PR10MB8345.namprd10.prod.outlook.com (2603:10b6:208:577::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 20:47:53 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:47:53 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH v3 0/2] cgroup/cpuset: Fix CPU retention during partition teardown
Date: Thu, 17 Dec 2026 21:47:45 +0100
Message-ID: <cover.1797540207.git.gregory.herrero@oracle.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797322208.git.gregory.herrero@oracle.com>
References: <cover.1797322208.git.gregory.herrero@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P192CA0007.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:5da::19) To IA4PR10MB8469.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b84348ed-3376-48b3-804a-08df5c7f058b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|261022105027099003|10067099003|261102123227099003|260925021911599003|260925022911599003|261022113327099003|260925021311599003|261009221227099003|261009223027099003|261021123027099003|261028144727099003|261021121427099003|261026121527099003|261022075727099003|261026140227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	4BgH6m8G+WL+ZrlCPtMc8eYx/pCCCtXb/y6mu+6Ab3uyHeK3dFpxm/KfUXsC1llq817lpVjOjtWDIB//GLKEA+5zOo4Zt06X2ziBWFkWbkrlpwe6wf/al/95t0X/RyY51LvIc3ZvalEJ2RIDDStU9IXKoDsISm+bx2ICW5UXIw0F5flE2MKD/4vDJE+Aa6n8RclkXuMvmIpmONPJVjFLQySopLjY0eUee+6rZ5q9Ow0irPVsyZlVHi4X5Jc8qyILTneRChocBn6kXNqkmU/gEW/k/C9DZ/Fkw/xU7tY6lYMJ6Pjw/4z67upYpILXMxoWUxAyJ3EyC8I9oUerU91oiOQGp4dYRNbQOSMMDe1Qxbh4b5JRo0jS1HxcF0o7iDcynNhx8ZvogfcDJHtWot5QJCZlI2mH5tpwA1fmf/ennG2sVZQUyVTSfyTOQ4cFV0ZcBjdBhuqoGLHi1zi47LXFAVloxAq8s0HzMqYihlKnPUyI66PKFOEb14i2z491vb/ioC2kGSL4g1exPnaBkh//P8M1/oAgH5+C6LrAY28L3l2gxZBZnicbk9EaYAThVJDPURREScX+v3NL9HEtmcY3Cz1H59F/gFcKq7shfDkxH15zhwykNeJTqs5ry1aUoQGE
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(261022105027099003)(10067099003)(261102123227099003)(260925021911599003)(260925022911599003)(261022113327099003)(260925021311599003)(261009221227099003)(261009223027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022075727099003)(261026140227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qcSiewI1isAzCxsuLCw8cc07v3htYEXpnXmbQUPZDV7R/9fam7IQ5j4O5gVE?=
 =?us-ascii?Q?ZTlNfngyu7rVDm0fJj2XBiJni7/S3TelvF7hL6rpqgms0s6ciME2a5I5b2bm?=
 =?us-ascii?Q?mwLaWM3IUUpkJ5qsBE+b57xG3lwteFtuySa9Bc4fahzsPOLqLPm+BvbInn0o?=
 =?us-ascii?Q?mg3d2dYY+q2xMCUeqKzAEexYFPCEr5MKIxhpwnRtYrvfwcG7uz19WMD1Mo15?=
 =?us-ascii?Q?Le0lbbjYRE73q7cnOyx608SFDGcxnNYK7xpDp7Xt+jWgMU4SAs0u93HYQz1g?=
 =?us-ascii?Q?MCd5AEAbwULKcfo+zp0uI0krFQNlUR8k/JAWdsVedWcx/BDWRzKice4m+QZf?=
 =?us-ascii?Q?8ILXzsNivxA0OyUKTvJZbPrTUEt+iWpHmkIgGQtQCbkvIZ395xLdjQvqvg3l?=
 =?us-ascii?Q?PWIDaKr4MHSesjq5dckWeNfD4SShRS2L+AJkArikreUamhng6bT90aLMYSlO?=
 =?us-ascii?Q?ZqsS0iHzJmPj+EiufqHxeYdC0SbUzznQI6jCRquN+80l5bD+mIT5U5GLZq2y?=
 =?us-ascii?Q?Wfcm6Wfky7Nngr8CQP5DrV6BCUvSd4y33w2TSciDj4pJ4SYTpOIRoj/iJ2I6?=
 =?us-ascii?Q?OqprfbgkXt8FvaV+xB85q9MAG63M80bioK8YqCbkmvCutuXF0BWJvoaEFhRO?=
 =?us-ascii?Q?M6apxJMw0GrHGwlVtFSf2ffIJ4haAUl9wS6ZfnuYvQRR4oAzJiadcvAithZc?=
 =?us-ascii?Q?HdenOoOLmnJDb0QNPKI1R4smqEtYtjriVYggU+V0ZtYvi1J323ISZK3nTMb9?=
 =?us-ascii?Q?06mVh0z4RyVx02OAxQKu/6o7Dv/3cQUozxlhlKYKI0aEGcDVa/FL/mJtos3M?=
 =?us-ascii?Q?LWZvIQH/uO3PWD6pwNiQLV+bX6mVYmh/JRGTe5PqO3lkUe2OvHQaqsXXOqbO?=
 =?us-ascii?Q?n8QX0CmaoJKvMSV9j9L0cMswINHuS4XRi/066zH9Jg9NnpU2UKFas4gNoiH+?=
 =?us-ascii?Q?HEfnT+3s679WfY/62V0e19qW/kgrgQXB7o+sORYKsUe8fuwB7xEIyKLg81+t?=
 =?us-ascii?Q?R20zWbUABmN/fxWK4smGL0AB+tMHURlHelpIvkWfHZynhQsxYfuBKWOTh9yl?=
 =?us-ascii?Q?4PvWb/lpi0B+MRq8RyW2ggEOTuKXtRwKqwxCUjKMZBqS4Nwf5SUoyNncobfW?=
 =?us-ascii?Q?EZA9lEL6UhaXE/TcoKSEDFtUBceaXbolO/tZMBWg10gdznsfzHyEVQKJoqE8?=
 =?us-ascii?Q?DQwQvQ0aLOhgwFGp+9f5QBRINYUhjjT5i365Dqjz0ZDQwdSvL6MOa1m58Pjs?=
 =?us-ascii?Q?FtCUikswB3mULVamDJMJdvgk6wi3zPvqComn5xo4sbopxZvnM039Hu7wbfBC?=
 =?us-ascii?Q?lBelSBNAILoFkeqdGkaMabEPZWScbjYSjBj26KReM2moHzP497htYAM6Cu4S?=
 =?us-ascii?Q?ZqvPHQZ08df0Vstur/Gd5Y8rWgsr4XCc542MrzDDc5fnzlQe0N+mQAtYlVcZ?=
 =?us-ascii?Q?tiZACx50WhoSUNfO2CHuXLIUBrLCraizgpJ0izJ4mDbhRKKY1TNkh0NPJ6d/?=
 =?us-ascii?Q?KgbKkUDRaih3xqfkg/coPeO1bhDURcN70BC7O13Hodh1ERjn6uX/OMHrvyTH?=
 =?us-ascii?Q?gqtD9eCBPYjCYtD/vsu7E4UL/6EF9qhQp0ruDlehZfWfiMQILuTGl+eynMvR?=
 =?us-ascii?Q?ghXi7DGBGRRGcRekDPqDFNYvNO2o2fGH6EbjnUjcMpyy4gi9kv1jSL4O0iJi?=
 =?us-ascii?Q?+JpGfhM/LwPsJGMnkifLpMFIYoztQtOLCHvpocGKnqtUQtGeK+kBxwSqbzDH?=
 =?us-ascii?Q?VdDdj6BHOjuBSP3tu0VFKYZML2T43lQ=3D?=
X-Exchange-RoutingPolicyChecked:
	GHVTYap3p4zU8bSv/P8n124vJsMCotPkw6thgpVE+RZ4N6oqzem6T5furrr4CHZqug9OG4Er5mVtAiuzGvgf7Y5hzXptzyXtkRyPBpIAAw7kwqSrm7KDMBQbAPIUZlY/SipZlR3XQHD5K2grU4FPnCCKfPP/DjSymLUDp90WN52qlWZIY6oaEMFxVNAGQlDVFaxRcf/vGqQhuE5QJAPXRgw1CFSnQbG6HgAon6insQVXPqXVX+l3Xyh/I1mSzyP/muzXmgXyPphbxXpPFs0VvfPCF/8F1y3nLRc//1fcEaYRZ2wJAS5fnfdzytmd5M0PTNZ958AB/ZfrgNy9yLLT0g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	8tpdA/W/joZ3tXVretloJLKfeF5S+RxDSNDEqolwPdNVkcxKG/gd6kp5BSUOeisBocKw43nChSEC0r5BnVxA3UJuE+ayeJdKHuM+diWCP0WVIta5EJEslVNw/d3P2OxAqfJ+HKuqblNUXV6qIVZNuKqEvy0cTTNMekEUuPlzyvFBvIOb5nDcpdy1yvwxukmUM3X3KrKRdZFrYIs+L9Axg13ohrprrAIr2sNMAyPPerAC567JWvOAl+3La4zm6ABieI3YlHXSdJAil7Tya7I+uUVBi1pkJwqXT9hKHQzIohE2z5DB4wKdRmqdmRIp5p1/idljdvNWNJ/mslh4g2z7yoTe8op6F3Ver6I7Glp00EIvNSvdDG56icKLBsxIMgsV/eETb5JIgf/2Ykcbo2EEodK9MKmAif8okldINcAX8PxoPEFmhe8C0z0Rc1w5Opf8exE5UopkTAq5qajwjP58BzCuPMCIPjTNzFqmBBGiw8+exK+RDGJZ2TJX/wGmWipQyQIu5thqDm0dH3fegboBjpjpuqJiaflDoZivscg4t8A7pofp45/c0nl1G85ZcTi4c+zuxbKqn4BeLMluEC6fz/nnGDOj9VsqV625AKo9oNs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b84348ed-3376-48b3-804a-08df5c7f058b
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:47:53.5660
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WfBKn3QpqkqEFULGVMmGZY5updLiZVk8CnH+a5HPw7i2Y0y/oGU6d1/n3X6soKWjeL1lHP/rhoRo+ccq/R96f9g0Bs2HOaCxm7eM1VGX6AU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8345
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 adultscore=0 mlxlogscore=999 malwarescore=0 spamscore=0 lowpriorityscore=0
 bulkscore=0 mlxscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612170082
X-Proofpoint-ORIG-GUID: -cMqKSDDuVC5H27hhUPvjN-8mnt4Lomc
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b244a81 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8
 a=EXN6l42dw3oRQ4p-J_0A:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:13529
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX/ddWkXK6GZ1u
 rUGasEG/8g3M8XL3txt2jS8aXJVlYvwGKgikB5mYIgPSjDoFYYlS2XbiOJ34UMbpXveC4+NtzOQ
 7qG+Ua6x/T/MwRUzB6NX6F/cDTjVvxAbHKtxyS9kluJsFH6jzVE7zmjum0DrKOa0XnbeclwzcF8
 rZjMZKjl6wP2VXVqQ/pQ1SuDLNo5mvoT/WEe+YLDZoEL0Gzv39JAOfPYpy3kTQ+75/ktbnESq+N
 CJVlYoF9dwMVv3kMEsL1jraT+jcRcC0E4Z1CFU+x7/vftO5NZzwq5N6TiMR06seh5YfK7wge4le
 aOfbcZedZtQZHuTBUA+htRwrFCoJNvJtd/lEACXZBPVES0RE+VoVFMen0Oj5mUeeepzVgiobyKX
 /Px3aOCaubSPin4OBGier07SeHh41OtgtzgvBObmZqXGjACivPs0PKAgB36PYVRRhxcqF/59g//
 /Y0jBjRMgnfW/YM7L+lZfa36Sk4NJjt7tdZP5u2s=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfXziDpSvux8FH2
 NguE7AOj+AQBUb+h5XC8fEqML7QQMN+P9U4QUyOqWL4PMjy84mOashonD3pRMYjyfBOs7Dlrrqi
 88cIW8g3GYCIA+lShIuCw9FZOsEN4xqhnm6xzyp7uAi9jCjz1RD2
X-Proofpoint-GUID: -cMqKSDDuVC5H27hhUPvjN-8mnt4Lomc

From: Gregory Herrero <gregory.herrero@oracle.com>

Removing a cpuset partition can leave its CPUs reserved after rmdir()
returns. This series fixes two ways that can happen.

The first patch preallocates the scratch masks needed to reset a
partition. With failslab targeting the first scratch allocation,
the parent's effective mask could still exclude the removed
partition's CPUs.

The second patch prevents a concurrent write to cpuset.cpus.partition
from promoting the cpuset back to a partition root after the reset.
It records teardown under cpuset_mutex and rechecks the cpuset's
state under that mutex during hotplug.

Changes in v3
- Use BUG_ON() for alloc_tmpmasks() in cpuset_init() to match the
  surrounding allocations, as requested by Waiman Long.
- Added Waiman Long's Reviewed-by tag to patch 2.

Changes in v2
- Allocate the scratch masks in cpuset_init() using alloc_tmpmasks().
- Change update_prstate() to return void.
- Track teardown with a cpuset-private CS_DYING bit and recheck
  online state under cpuset_mutex during hotplug.

I tested v3 in four-vCPU x86-64 guests. With both inline and
off-stack cpumasks, racing writes against rmdir() passed 2,000
iterations each for root and isolated partitions. The parent
regained its CPUs after every removal. The off-stack build also
passed 200 iterations of each type while a separate CPU was
offlined and onlined 408 times.

In v2 testing, a 5 ms delay after the kill callback widened the race
window. With only the allocation fix, the first iteration left a CPU
reserved. With both patches, the test passed 100 iterations each
for root and isolated partitions.

OpenAI Codex assisted with analysis, patch and changelog drafting,
and the failslab and race tests. V2 incorporated feedback from
Sashiko's review of v1.

Previous versions

https://lore.kernel.org/cgroups/cover.1797322208.git.gregory.herrero@oracle.com/
https://lore.kernel.org/cgroups/20261214205302.12083-1-gregory.herrero@oracle.com/

Gregory Herrero (2):
  cgroup/cpuset: Avoid allocating masks during partition teardown
  cgroup/cpuset: Serialize partition reset against writers

 kernel/cgroup/cpuset-internal.h |  3 ++-
 kernel/cgroup/cpuset.c          | 47 ++++++++++++++++++++-------------
 2 files changed, 31 insertions(+), 19 deletions(-)


base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
-- 
2.56.1

