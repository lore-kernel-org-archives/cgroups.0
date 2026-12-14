Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797281739;
	b=z/rgSc9udC9K4friOOpLwdnkfVYqA6samuJNxY4D2R1tldmMy5GjwBVUvD9eCNjgjkfi
	 /CdOoE9cPXsQbM5U/rIVccZypg8jcmc7Pk8y3lnKXWfKijxDVw96ytlH2tYB3QYOYzvwX
	 rF4Hb/EpwIFw8DUnTv9COrVO0dVLSrfCaTAOW668E36yoUKyAC67SI8MWNkQa+ahCOxgk
	 nAKB751uYLFViqoJ2gGA9Ju8Z8HYFMhJsEppzapUa7OuPvZ+DTEF1ti3oKyqDvRAgHFPB
	 Uk2SAhQ8pp+XZHLMXPtq6GXqp9uiGMPwGcgrhsrt3vua5QIijx9HZa7KNmnnOe/zCNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281739;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID;
	bh=H0qZCQXOjmcoHTPgNqAH6MXHEHR5mDy1B0Pv5d3Ccfs=;
	b=u3CToF0GZmrxym1UjbYgKui8Y8PTeWBrCM/vubVxkrb+qFFkbua1wwxaD+jQ0zwLE/xD
	 xsiQaH3+uWLMvUwN/IU5ceBcxqVmGWf2eh4HucA12+8ebRWKq9t0WymT+0XERxB23hf6/
	 4nK5bEo5hImLJ3LHK+bnOiOfsvWznNeWRqTM3h7Zobdr+Hp7S4H2Q7EJAXi2vZs1SHAKR
	 ks0YNtOCUcU/h/1V7Ljde4t8HbfXyYpwZrUg+bjesctK5TOMpPkGqEvh+XRuxAN7RNHM/
	 +3zKEd0/QddB4i8WP8Ykf2K2V7Xgs56ZjL49fXzoeEgBout3zXfr1j7134PBd0Aj25g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=igQdhN6N;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=TA7GZue7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAD0606A68C
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 20:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAD0606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=igQdhN6N;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=TA7GZue7
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEEth9T1410453;
	Mon, 14 Dec 2026 20:53:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=H0qZCQXOjmcoHTPgNqAH6MXHEHR5mDy1B0Pv5d3Ccfs=; b=
	igQdhN6NhHvKZxi53MF8E0WQtVZIw1G9mDMkK7/2YSIuZJOof45Sf1JQqX1bBNf3
	Rn0soPMqMXrBxLZbHKtY006s/zGnWoqLEV6S0I8168ds0viHD2Wtxq6M+hgtO6DX
	a5hSof8DBUXhQU2n/vGVkLkpXHJV3BN1ZVwOQ/KwW9E4OJa6tKXlVP30MiipXW9g
	ssy/Ked+vtS1/dYnLCtOMAll7ckweJwFOzrxhFJhti/R+o8cPur/JbDUMCwdMOGs
	KB5cdCulS9Gt39ehXcKovqfwKxWH5SwB1Sdu6tEwr0nffJhCJcWVRzXSTzmuGyuR
	HWGp/0Fb7ObfnmWgstYXEw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhbjeha-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 20:53:17 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJJ65a2218686;
	Mon, 14 Dec 2026 20:53:16 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010067.outbound.protection.outlook.com [52.101.56.67])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jjpb2u51t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 20:53:16 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uMQEE6Q7JZhht+mFHUPEx8nOmin2WcTwzdPAAT7Nk6i3CLF7f+oqduYWrI7QylC03ETV7EnRS1SAPvsNIrUYNV7iwgtp4U8yetpflqV2NUCoTcDwtRQB2pwXKagr9G1bWgXLk5PGOGkZQwMTsCbw0zWqIIbUaz8pBH03FVDcPADcP6YeKDB25QRhs3uyXNoKv9vrR8wzKNS2JQOELH5eRlm1W1U05OzOT4AtrwWZO0LcwPtLPqNxUpM6X//+BoVY04P9Z6EUUv5YOrVXwKTj4HxQ69CXCfOLSuVmgeBoDzKeHs6nVgMxc+zi7YcCKCIEGbiIfVCB+AZHkuEHj8ZIYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H0qZCQXOjmcoHTPgNqAH6MXHEHR5mDy1B0Pv5d3Ccfs=;
 b=QGtnTuxbZim7akWgzCibp0XsNB7LVFtSOedvlyg4JoeIAAXQL1VM8stofZLyCPeE3f9+ymYRn5ZdsJvBumRvxntD/Yi89YuYyFmRP1VQ+dhAgEQHB9atqd3vCslIGVahv1+4/ICnmekk251/c9kjpDw31WJt6ah6kQxPnKmgL6Bik8IiiUHzHdxXMseZi6PROb0BalqjbuUtDVXViyfq4Z7jJCf3uIkzZ9zW8f7JmFIrg89WKXL+0NjVqnUQGr2VT+mbGyKcyH6eS7B1z/gcg5qBXf/jzN8gTV113bpKAgoaDGqX8pLELflriNazowpqRjpWhGkcZ6z3yW1vVqLsCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H0qZCQXOjmcoHTPgNqAH6MXHEHR5mDy1B0Pv5d3Ccfs=;
 b=TA7GZue7bB55/L3Te9uind6ohLszAuLuUeRMvYsUIoKfeaCBqrudhIqwRpooYK9cepUW6GdtWaqO2Z8/o5hBO816CIRNY11rgeNrMlDBUzbohdV7ufcme5/LYZN3t56xDjqkY5SjCiyOdVifAPeGXclE2m9YgYWSh5YpCRgoqK4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by DM6PR10MB4234.namprd10.prod.outlook.com (2603:10b6:5:21f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 20:53:12 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0688.011; Mon, 14 Dec 2026
 20:53:12 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH 1/2] cgroup/cpuset: Avoid allocating masks during partition teardown
Date: Mon, 14 Dec 2026 21:53:01 +0100
Message-ID: <20261214205302.12083-2-gregory.herrero@oracle.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214205302.12083-1-gregory.herrero@oracle.com>
References: <20261214205302.12083-1-gregory.herrero@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0335.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::15) To IA4PR10MB8469.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|DM6PR10MB4234:EE_
X-MS-Office365-Filtering-Correlation-Id: e4e7325a-ad4c-44d0-c1a5-08df5a24443f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	n4d0n5vqxGVvBMnM54jjQtbgmh1nInVJy8XLM/hcfPnBHGhTt+qLN8dfj63hQIR0nHuEbeRKB//LYcqRyqrgiLsGB/TTm7t9JjCv8O1xtW1eV3VZaFvw8oi+EXtR0SIRTATZfA3qPBJNsKAJEMqNewEQZ8RDDmtKqvBoNavLZdY1TsB4w6WM1ecAhWtZZUe9oXwRdldt9Z/cVe/mKIffNlLOdbTfN+BXPXc75SWFpn2FsSNKn4FXFoEvjVyBRXjSzTlahizGIoB0oPXWk0yHF30PSQDQABv1wpEd7Fs4TznLGydXOqSVnrmTY+ImgBLtGwUyVaVV3E87pqMptvCE988N5A1HxMRIdrZXmdTLLN3Xb/wFi46We5qlgQcDlCnMhhm/PIrblgB5ukj4LYBAYzi4vi1HxPhp3vx8bQMRXVWuWO953Bn8ItGJLxc2Fg/aEl1PMQXr/P/uQdICzPi521GYUO0YmxtgZ69cR92jfeWRaXOx3eUXSuq7DV++lVqQqXV0x7fcbxiPFdMmkAu+DMeDNVGNnEmqn5ltqDzYRPUUxNCgMx20kH9TSUC+NNavl93ifofC/j+rNu7F1fB/61yJosDwhATxCP07kPv8SXPM+gZij7mnRZt2Sp65SZWe5pTNE1utjR6liDxSm8tMud+Ax6hihLvcE/Ku4lLLNIs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?D7gWCE6Cr03Xy8eTBFMBu45X6d9+FfaHPz7KLNd6wXVCys/73dikbGZsS3io?=
 =?us-ascii?Q?quCru2dfILSRLBzX5dPVYkdZdu8VqAhLUA2j8MEEQF/Nf2gozmGX84yDnDGa?=
 =?us-ascii?Q?nQ7JILf35nQOYaJuha0QCz+DPE9iUWeK1IEP3RXBvQU6oWAYvBra5+t8XR+g?=
 =?us-ascii?Q?sPPPHJ04y4JvBfQ/YXcqvf8wCoqH0qJD8ajmmDiRTTSlwMddvydGnm0J02Gs?=
 =?us-ascii?Q?a82zks2Qfy5cXMji0TjVKeItJ3zZplnM93fOlsuxpOwfHIhKDQkP+5Rqj6tD?=
 =?us-ascii?Q?TZUwTuTF3DE/aWGCXHxfFLuGr8d3Odci3zI5RpbN4/JcqqHh8fYx9bH7MKkz?=
 =?us-ascii?Q?YfA2gKgsXdTqAgIzb0B9jkRlK4PpRvoCyQUd5wWAIGPG7JEiu14UloCujhT2?=
 =?us-ascii?Q?2FoHqW+PC4y4DxPFsQ3g53a06Vupu9fR4173vuNkGv6fLzOR15VFf92410D6?=
 =?us-ascii?Q?ePOzc4n/ltbhmhgANJ5ELAxhMv4/60iL2g/NolrotYo5FWlAAN8MvcZNbGlW?=
 =?us-ascii?Q?o5vYsow/5Qk9WsD+Emx4CFkWcOF5jaStHy7AQFGovtI5ujzAUCk8ZruEDOyp?=
 =?us-ascii?Q?RW1mB7USxBIlQFSuqcpO5aO2XIEJkb8H4IisPwX4Qx8nTd6+yjEXQeMRAvJG?=
 =?us-ascii?Q?S5dHAbbcTyvO9lWoynlRhYS1a8HlYf2ufjYGxQMzS1dGllD+PsdT4LYxJtvA?=
 =?us-ascii?Q?xsGtiBUBNOSSnThpunQ/S8vgd4rBdGzMRoYEa4cTKluPE8Nxb1qSd7YeuOlr?=
 =?us-ascii?Q?8AkoYUtSYieSMWoVQ0cE9+LdPjBnzOBDfJXKFLD0ikBFs/XKAaYboZADgDVF?=
 =?us-ascii?Q?EyedilP46AWwtCY6lmpu/28RfXp6UY9sz5sXePMhn3F6IyLCk88fMKDZ8usI?=
 =?us-ascii?Q?Lr+3ahoNtAWWlCwJDbgktz1pwBRE6OShJTLBKBGy55pD2yGutKFejaK86Cea?=
 =?us-ascii?Q?DtQC8Sn35i42bkDD4gVpOLsN7osMvnoK/EX4kIERR9/yMgoj3IAAEMiwndeG?=
 =?us-ascii?Q?T/zYDbN0lV2z0JcmFVIJTum++gYaapFfYp/lcNzq33wpHvtTstEC744q5/Cx?=
 =?us-ascii?Q?lL9r+dF87WeH3zSqutrv0q8jmOyJIMbP8jclSrMxhaeSxsx+vtnL67CUqBes?=
 =?us-ascii?Q?Mt2vG25xVGlyf+ijNo2YQaO36U3tJsPewFv1bMBB7iLWSoj/UfyNCIGk+MxC?=
 =?us-ascii?Q?xxlna8susvBUagxxwoLAVYuIi9lmLKMhB9LSW1Xg1VQkoo1jvgQQge2oLWzt?=
 =?us-ascii?Q?pllFv3ErCQ3ftM0IwLEnCJ9voNvHlmgS89hekv2O4v4sT5JChCAkDx9Ux3RE?=
 =?us-ascii?Q?PKon4YD0BAreq+D44e4plMb1wojISekUmHwfO1PhMH97KYRcCjidLBIw5Hbk?=
 =?us-ascii?Q?srWVpxIJ2vLPkXAat3ZbHG3SrspAlu0D00YN7tPZ2l53RS6ih2B5Fp+WVEnE?=
 =?us-ascii?Q?zb9cph92WzhemzDQDYgV3FB6t2doEDsHCDLkxETWjsOkHPAKKd2mX1qR4TUz?=
 =?us-ascii?Q?nLPRpFnTC2R/tZBiAVf5Bvy8JdhIgqR0/4BhxcF4RzQ6m/cuZShoT0zfphod?=
 =?us-ascii?Q?02NWCQbAJZ2d0GyQvwliv3oAmRsQiPewi4pIlYJePM8pRagIx2OHpvtnQEsA?=
 =?us-ascii?Q?q5K1P+djR+1jaW6wRp1F8tDW0uTtSVhb+pjCNsLmu4J1qj18dosFLg3SyExy?=
 =?us-ascii?Q?HwMSKRpMb16WxqYWNmmtFb4xm1R5r+KVBRf7dkanrNcWtAfuSyAg9iQ+r/Dn?=
 =?us-ascii?Q?bNfwl/TtN01sBgtAQMDXRNcnn5d3+qw=3D?=
X-Exchange-RoutingPolicyChecked:
	nKdsGrPwIX0W4hp+wL4YvuRxTDWh+Vf7keT+PVKCV3uD9MLfq5OVVwOaPyglFHVdT+1Q99gqZ4tX5NAc6zG6fSjg7es8X3jxWlypIlGP6yw+C0Mlf6M85TB3dqpZeBoMMHE7xAlG+hPJnJnEO4tOTqXkR/4guuUT6M8AXVnQFrf+APYI7qF1KVJ9V2MWZMdmh4/IuDI1uqEZY2B24WusNHtQxyikTxU1YBzkPlJhhVpkXOKz2JYKL/yCsRNnVTPFBqjnyGcrAhFAN9qOYM8bMFNFXzvxkbFLMBw4Qgigo1DgkG738qigwU/j/VNAqYHk+fmHQamImLwzd/UKJ4+O/A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	HThaHAGNXtO/UYDwL3egHTgqcHQHIzXI1aX81ga1W/gI3q5T3Y/7iUR11r0fQCiI2iGnLmpSOnGBkLkUt1M6Rn3IAkFzpnomCY536gkxw6TScKGj/j7oQ5qCVmO/4rwaaiGC58nhyvcYwI7rHn4D3ip6tffZBEERurPQRLMRwD7/sCFjhZh5E7+PpqfG+1boHOU3jIgKw9JHmnHPRCBBAKqnbcHdinb87C9ery3Q38vYiYRUyG8zk7m/QIMMFNJkPB5aULhqWLFfNdV6tzcL9zcP3TxUu/szl3TGLSL7bB1hV7HSdU6MVyArahve6voPogZTI8ZpyzdQt8wGKMxkBhnK9/Wbi/7TyhEWl6p/uM0pouLkPIwPLQv1B1P1CDpt8uuv5f3KeYqDlJMrBbH9KM032VInrC89MMjXE7GlL+L0iwAz6hUxki89viuVI/1gaEn4CuuV8VHrZ5TAVcFvXKp+TTmA6TDnyKsqMkY7BLxGmdcnC+SN4dYe+k1jnp0PO7HbE2w+3tpEZK0/qbfsVYCbgHgWZ1Q8J+SIC1sNNlD6WoS5zvXvnz8po+ITxrnHUxn+XpeNvL47a4VjwzNSHj4WuTHJyxTI9X4af8Om47k=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4e7325a-ad4c-44d0-c1a5-08df5a24443f
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:53:12.2722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SwoEkmmsB3RZ/E6ktZcXEYa0qrLTeq5jbWCykN4H9tt/uZl47bInZ7W/izwRRCmuvZ1N/HM5Cy6bjXLeNpq9RuU/wVgFCDbWF8Hsa355K1g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4234
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 malwarescore=0 mlxscore=0
 bulkscore=0 phishscore=0 mlxlogscore=999 adultscore=0 classifier=spam
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140083
X-Proofpoint-ORIG-GUID: dPo9YTkxhtexz8UTbfifduxWAFrHPyJd
X-Authority-Analysis: v=2.4 cv=I7Lw19gg c=1 sm=1 tr=0 ts=6b20573d b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=7Gl3-_t3PgB9XO-mQDs3:22 a=yPCof4ZbAAAA:8 a=Z8m2RVY3gvvFFAvSoYgA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12092
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MyBTYWx0ZWRfX+NPr3/r/JIFM
 XsxZZwn1hKsKvFkWjQrhTksf/qIigHjdKplPS8akq31a5M6Z79Xm6H0PY9X5d8ZJiDEzu2CqFip
 /J/BF3czJtJyz/4TwE9PPJdAmS7CqeCqXK2N/n9DfUnsPpjRx8Ps
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MyBTYWx0ZWRfX28JeBJmMulTD
 R1MuZDBP3/mltaHiuZW4oWtZNEOYDzu+eOd9qj+QV0mb6DYrpVZ5HSVpUQHxk4klNoxRgWn4aIk
 LJi4qkCFHvRvvyB+MQl4jyrwrAloZNnMek7Vr7rebZ5x0k8mbLmQ1GBH9uz+BnRKu63W6AK4YTR
 smDO7dHixkThsGAudHGjJmZsk0PECa8rljn7Nsd3QUtPXbl/EIDcps4wdH0qfLkSFwZHItumhjW
 SYJenyPcJWdYjEc1dkR+XBwtvwrwEAlH2H0YF38YaM+ABLrJfZldPKRXg2BJPfl+K/yBTN86e9c
 e+OMkxDphRLUpCyEkrquDvYfQmZUVmlnOuwK3VzeAK/q3E1/UwvhlHpcS9hR39roGG4ud80yeAb
 PBNmolnXtHEFasdARvlcfSFBBi9meLX9EyP3uynL8d0hKOlu6OIghny9Z5i6uA2UrCARrYQ1h1Z
 EbcUxv12L9Cs4hU5ziHEEjyfmnMyRM5mtrfadOxA=
X-Proofpoint-GUID: dPo9YTkxhtexz8UTbfifduxWAFrHPyJd

From: Gregory Herrero <gregory.herrero@oracle.com>

Commit ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
added a partition reset to cpuset_css_offline() through
update_prstate(). The reset can fail to allocate scratch cpumasks
before returning the partition's exclusive CPUs. The offline
callback ignored the return value.

Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
partition and dying one") moved the reset to cpuset_css_killed(),
which also ignores the return value. With failslab targeting the
first scratch allocation, rmdir() succeeds but the parent's
effective CPU mask still excludes the removed partition's CPU.

Keep the three scratch masks in static storage and clear them before
each use. All callers hold cpuset_mutex across update_prstate(), so
they can share the masks.

OpenAI Codex assisted with the patch and the failslab test.

Fixes: ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
---
 kernel/cgroup/cpuset.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 089f22e4a71a..717514c46988 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2942,13 +2942,25 @@ bool current_cpuset_is_being_rebound(void)
  */
 static int update_prstate(struct cpuset *cs, int new_prs)
 {
+	/* Scratch masks are protected by cpuset_mutex. */
+#ifdef CONFIG_CPUMASK_OFFSTACK
+	static cpumask_t new_cpus, addmask, delmask;
+	static struct tmpmasks tmpmask = {
+		.new_cpus = &new_cpus,
+		.addmask = &addmask,
+		.delmask = &delmask,
+	};
+#else
+	static struct tmpmasks tmpmask;
+#endif
 	int err = PERR_NONE, old_prs = cs->partition_root_state;
 	struct cpuset *parent = parent_cs(cs);
-	struct tmpmasks tmpmask;
 	int parent_prs = parent->partition_root_state;
 	bool isolcpus_updated = false;
 	bool disable_partition = false;
 
+	lockdep_assert_held(&cpuset_mutex);
+
 	if (old_prs == new_prs)
 		return 0;
 
@@ -2958,8 +2970,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	if (new_prs && is_partition_invalid(cs))
 		old_prs = PRS_MEMBER;
 
-	if (alloc_tmpmasks(&tmpmask))
-		return -ENOMEM;
+	cpumask_clear(tmpmask.new_cpus);
+	cpumask_clear(tmpmask.addmask);
+	cpumask_clear(tmpmask.delmask);
 
 	if (!old_prs) {
 		/*
@@ -3088,7 +3101,6 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	update_partition_sd_lb(cs, old_prs);
 
 	notify_partition_change(cs, old_prs);
-	free_tmpmasks(&tmpmask);
 	return 0;
 }
 
-- 
2.56.1

