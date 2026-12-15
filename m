Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322346;
	b=QY7gAMYg7uoardBQaI6C65RsfCgnrVfdjr8S+dXCpxoSauOd6YWLM+rMKzXu7tuhpoXz
	 jdXf7MMhb4tSDNhj9su487y5oquUgO4kpLYE3h1GVN8kvpSQQJ/QOQifvXc78YatpbnDE
	 rx6rPqa0dAsOrIb43komYML4yVvAQK140/NuFqieYBEER4JQYVFW8wRxS/qhGAPYV+Esy
	 8z4RPfAGSPuD2ZpE7hifVl1ebZmDC+egnjTaYoVWcUb4NycieV3ZGb0ZX+sMLzDFQOZRu
	 l9nfggYEvQ226Kya80iAi6fSx6JiCpQYt0eAZYqQSQiLLW8iHbvA5au9J/Ks1vZ12lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322346;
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
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc;
	bh=xrZqk94KGRyhpfyWLyuwVuQrRw49ZzAV/jkHsg/CL/Y=;
	b=CSKuAnlDHdyObTtRAd71SP1hZVCxif7RZ3BuY3RcV84Olnc44sW65LaGJquOrSY9FCqL
	 pv5ZL+diNEGFelbUA91wvld9o5oA0iQBxK4CJUw9gJkJbV13lcbJpbpc+bTY25s2oe6k7
	 hPUo3WohTXX48YBk5d1np4QqNdJUjoCZp7EqKtcDB1LuuV/XB2JDX5y6Pzq/YMa2qcRtQ
	 B8wmwP60oYxvKE7gkbdV9G0Lu/Lg40WYzhHB1gB3fEmMy12YmhOLNyWvPRdNU2lB+pZZV
	 INQAczxXXzRYKnR/nhTSyPBvkBzGLYUPLCneFtJ1JzmDYUAB12B/OmJ+8Fh4/ZCADdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="CE/TxM+c";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b="HEW2K/XY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22027606A339
	for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 08:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22027606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=CE/TxM+c;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=HEW2K/XY
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3tfPm1218273;
	Tue, 15 Dec 2026 08:12:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=xrZqk94KGRyhpfyWLyuwVuQrRw49ZzAV/jkHsg/CL/Y=; b=
	CE/TxM+cQ6dttu2XotM/HdvFVyfFH4clB/5JYo1AVmP0dZwJTR7UWCMAAs8W2p7i
	in4GsSIpczy1L0PDOIfVXIz/WLMcuSWjthY5oG+nYgRDDaWbVR7RdJpj2flLp331
	+NA3RxlWoXD0Mf0XJmTorJc6gi3V4lz1gmNz8oSIYvArSjrjdHlpaNMPsIAohBwE
	SUNqttkc8kJVtOTHkWeJu6hPlcV4GLt38EOYLM3uYfjGmnD1WhDkPuSx34Cgtc7y
	JP3tF8kaUAi93X+7kzGgdB2iYhfTNi/7EC5RzDLsL7EPycyRLDF2R9MzFIIlbqDs
	FqRbJc872XGTJzoO5qmcLA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyh53e9r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:12:10 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF84Rci1258462;
	Tue, 15 Dec 2026 08:12:10 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013051.outbound.protection.outlook.com [40.93.201.51])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jk1qh88gr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 15 Dec 2026 08:12:10 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WJZcrm7CZwyn1jVD19RKZHLFCTq2KY+6HJQP83SlJJ/T0qKeSedhEHpmPqbKbTH3VE3j+aqtmQBj0/pUX6sX+eW2sM6HQ9PPPocPDbXoCvSHv6p/zvft2QmeOL0SANJhFdB2ncK/W7ojONaKyaxh8+2lMpfLEpQh68AyYbamwobYsUyd1nqaSJKcwPDme+ci88u+kVJ2NghQtEvRaeuhkjUiGEZleBR56cpaUzgkted1i3bpNgf1GJKG0Su9uuMUZgCkWpYOdMsgZQkKsRsJqg2rrGlM4aI7o/ghTj2NR9VWUhuZysGgSK+lqDyAJqJ4SkxXu9+9WAo7wmj0Euuayw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xrZqk94KGRyhpfyWLyuwVuQrRw49ZzAV/jkHsg/CL/Y=;
 b=W0kwXiqQh5F4i/THuP3Jzrh3+ZJy1TAKRn7uPnvgb7sNSdDqhzxTByMOtNMlns2sRBF03tefTBCNoxJuyVPagmKTfFtnt/LlwGOimWTfOjGv/X5q8op3LI0M/Fzh3fdCcnsGMKIUVyueSpDE0czo7D4FZjtg4IKAEU4TfzGCyjgEoe0RVpHZkkFlw4b6GTPVJ62Zscwy6FNccczJu7LzszR+tZkdHLj7raquVkiYHszL4foYErdiOuOFNRiAo/QO9NR4d+tHk+6EIFQh+lraSr89+4oGDXJOXhFDARKvO2YrFWG7hsFyuLObuBltgCNdryZ018M7ZR23ifpLmJxubw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xrZqk94KGRyhpfyWLyuwVuQrRw49ZzAV/jkHsg/CL/Y=;
 b=HEW2K/XYofpcsDWXEA4WORpRvQsMrUBmholU/5YUXtQlJYNUh1J1fioyfBxP8bYcnm6KaQBZbTI+67NmO5n+/uK+6i9qdTWonyKlyGrvvIztU3TXP2rwBT4dL8nYhfarvW8KBJplcNekwjGqbbVidv1dpS5kCUsnj1bztsKZ0zc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by IA3PR10MB441089.namprd10.prod.outlook.com (2603:10b6:208:712::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 08:12:08 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0688.011; Tue, 15 Dec 2026
 08:12:08 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH v2 2/2] cgroup/cpuset: Serialize partition reset against writers
Date: Tue, 15 Dec 2026 09:11:46 +0100
Message-ID: <0c7868472c0434928baa08f637a0819dad83498c.1797322208.git.gregory.herrero@oracle.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797322208.git.gregory.herrero@oracle.com>
References: <20261214205302.12083-1-gregory.herrero@oracle.com> <cover.1797322208.git.gregory.herrero@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0117.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c3::20) To IA4PR10MB8469.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|IA3PR10MB441089:EE_
X-MS-Office365-Filtering-Correlation-Id: 9473bf9c-2fff-4a4c-702d-08df5a831ccc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|4143699003|18002099003|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	r29NnpD+ZMKQHGmuT6TpWM/z2xJnYEsLvjznl8hUMTXk3qfuXrzcIgLbJ+f6mJamfbKBuP5qx4vDwxxF6ekgrKg4zcXqZ9cMAopUjzM60EjfIQgStAIo8Xf8BgtCeRDMZu6qXIN2DiVdCktPGe/cELxy7q25IELqw2ezT7Qq+1aHPGn5uQRzO0vO4SZJbkqSb/k3br8wQBgxQpud3eP3NHEwYVZEMQ7tkaW4Nx3luIGuYJabn0Z4KCJxDCI/+r6OpiqOwm+VNAQjSXr/0bz0NN3uG6Wa+LKQ1n0pcyDltT1O3MpAfW8b/6qOyIEbcjn3CONuc1yRyEdOvsr/YZeX8hBr8TiXF1IM0AjdfBtL+SbpiWkm3D604XUG5LoxAJLWW01rzqOawnoCR0Uh50/TUZs/LgfebsNT4Gh9/MAvvL4O72i3LcEz8+SbE3vDf0zRzXca5YbeVU5MHtciQDXFlYUGtHOF59hKzm9965b3h6NDJMML1j7xIcDTTNpqFEfCiNXsHaOvzq7/djx9RPnTKbagNsnvLoCqQkj7iK9alU92IFyf1B6m3A+L3a5Qz1OHc33E4eq33R9G0yh89Um2Y3mMmS7noMzjXwPJUENRYCGI6jCCgkDq4InG3WoehBHC6G20QmAOmXpNlGcFtpww7aa4o3n+u/9rHrWb7NulYWI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?D9Xv+X7u3ukPhF/kyjrdxbdR9x8ZjfJcQpY80krJ0la9pb9WQHvXKlYmerbx?=
 =?us-ascii?Q?bh69EgM0lRx6PSXAnTWyG/5u3PvkVmGjwPXiqIehDajfMtFXvO2HUOzB/uEz?=
 =?us-ascii?Q?vUmJ0cwiWYz3hUibINCfDi2N13hPvSyxbRbmR27NHgqB5FRL6dj4Wg7cNkKU?=
 =?us-ascii?Q?xOYPocf52bWTeQOfVZAXsWo20zs/N+98bfFJN9QWLKksTQHeuI5SIb//ofDj?=
 =?us-ascii?Q?KoZTDepxlBTeAEDigPbyzIMU/jlOjEZtDuMGXQQBphN7Iq2kjp/ilIj4B29h?=
 =?us-ascii?Q?bxm9y6ERa2c37tjBVuQuV7of3ui+HfQa+rdYXDnB56lI8yfdQEMEU6pe68kD?=
 =?us-ascii?Q?sWbaTsjAelPgVndSumHC83l/N+QR387M8j3cyDoxwL/mP/6dkwnxCsrBsyDT?=
 =?us-ascii?Q?rFzIhijeCbvbmdbBv7XD8wAEhCfX8kf7P6SUzgKtZCmcLfsMPlfR8Djcz5nr?=
 =?us-ascii?Q?vZnPlNQZHAJcyOUJvQUUyL/yht02iMYS/bjyd69k1qfZeqAbVQjcBU/eIPbv?=
 =?us-ascii?Q?cQ/Bs6E/zwaJ3emjo6sNO0FbKOnUIIr9w2X5gaHx1JqvxaGEk2vM1Zhy0Iw5?=
 =?us-ascii?Q?zR4i+U8CQcUHUfUPa/pSGxAqaZ7N4q8Svbaka8aOe/YfG+8AieSaZE7wrQmX?=
 =?us-ascii?Q?85/PpevKwgBV38QDmRpicyryZTZVTTIKX9/tj0/4RWdOBGKg0SsdpR4VInCj?=
 =?us-ascii?Q?9C1FVPMftTkzNcVGMxZHxRVG4Y4NH60rA/9nJ0OgJYt9reN2NhwnvJwUqCtO?=
 =?us-ascii?Q?ybAWLIZm+ettV3QTBa5ZHg5tlRTJeqKGqArrPu+nGIud8VDZH4fBBCdsb23d?=
 =?us-ascii?Q?G1bvTZERX9FSTRAxIyMxMFO1wB6TzKv5Fat9aM2CxSbJcf72BnJ3kK+9/q0S?=
 =?us-ascii?Q?TD5kxF/gjAlHiQAlNVx+GieQtKe1q33w7vDzaG1EDEfhb/SKk34YidohKmZr?=
 =?us-ascii?Q?5kEvfOjd4kXhhhIEw8UWtHrAeeE6m2MxD+2xO0gfEfHGDGrkD21QevXThsrJ?=
 =?us-ascii?Q?jz9nCPoagFAZGeu7IvusAev4C4OC1YDzkMHxS2hrL2ZkLIIP5eaeRaK22R3s?=
 =?us-ascii?Q?X/7xm/aGW7db9vQ3j2lEnDJbbY5CSNMS64BDlbEALExI0IRnbBm9TecqbwWm?=
 =?us-ascii?Q?SyGtEzlklF6dj//QP5hIyqy+PvhCK9kQob6PqHXPjaEzMHEYWMVNmJqmP2+j?=
 =?us-ascii?Q?LZNQ9pXWEiyFHlHIud1I58t54xUczpHbi9tEy2zsvobd6nokzzrUfVOW1UeZ?=
 =?us-ascii?Q?paeT7K9dU1sHTxcGY8p7ByOHs8MBT/mZYL33H4Ic0ZPmt6Igdgu6gDzoy3eY?=
 =?us-ascii?Q?ydLEGMLL6GcqAa6iDuA3Uc9SQXmTwdnBCzsViO2RxH8Co8qRYYBr5ld9FaET?=
 =?us-ascii?Q?UXKcWxmPdtryMaP8aQ0cPW+uFMlk4/N5u77pTGBZoxW1XEV1qlKGCeig4BwA?=
 =?us-ascii?Q?nPJ0lApVHub2h5XheSPIxC9ouUKQ5vPmCikZ2gnGA5tsA3C8T2H7aB8r9qOE?=
 =?us-ascii?Q?4p933zHPTEA0M92h+/4SITmR88VpLGILb1GFW1z2nbJCQUgqDjJ6CixtPoIT?=
 =?us-ascii?Q?gV3gjBGLMSZx0TCAnAxFpdHJwkqeMYp2RLRR2kDNid/JqPazRTZGm7sc2+fq?=
 =?us-ascii?Q?F667+8R7ktT8mionp/Tgm+U2yZZbbcJwq80+v8D2/lCAJMqsfJTbI8czcLHi?=
 =?us-ascii?Q?H/ppbHMBtFVWV+TcwPytS2k1pBLqYYNFDDhbnL35j6aydneqmr05QOwqXAca?=
 =?us-ascii?Q?5/Lp5ZYB9Q5/eH/rTX2ZS8G5B+QNuGc=3D?=
X-Exchange-RoutingPolicyChecked:
	ALGiN9HiMbxJgB7Vyi2rdHZLYiAsl6uakNyfdCbaJ8WSaysH0pe2unYsHkc39m21/Fz247Y7L2CHis5n0lHaz+5WGlHX5Zlg0oKYhJ8V3Anxb6tDoedkc+7cxI1+xQcQ3bR+JzEweKLjjxFnElx3NSIJDDprKQGTWfEvWcl2EDGXplMLHlJIYMadXvW1gE3zpcKCkc4U3C4DdKblgOX9jzwMN6ZJdKPQM2mQ3/K0rzmF+LSUWiv2EflIQZGjbxOTc9TFAVLPfYeh45pROgnLyZRDdpl5cEPvNDl1BIrEL8sSGEgg7AFOYgFwEnLyy3RcCm/GYHwcWmhERb3uN3Fj+w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	xLxpKJwUmqKltDtg6PMVVLpCEczaJYb6QUQ/+uSGUzRbTZJpD+B2+kUsRAqvB81LtWFvjauSfJ8pHc/360XIBndWkjSQn84n5O8sN6TPXHEx/0f2isCC3LMByT4KQHvLHo+PNBLtR/dGgNVR0lZL+ueKHLbQb6zoJpFUSmoH4wPHg0mKfxJKY6pyN1hjoYg4iuXiX0wglOAGZq4dj+JYPE7yI+1ZdF8AAivQxZLb7dvBVmhL6DnUr3KGcMuGtUeJnJtW3s/u4dqVPQbQW96x0ZE2hPwB8xfAF+E4WgyQwN4HrgL45LtOtFnCQ22eT283Ecx4ZL0JI2MQLCHbVfgimeUFm08AOdgza6ZT9h4Zeh9jxqrElsFpunKGAS/K2aqcwZoY5vsVJRXuSUBhzIo/YDhQ3sGQJvHXJzT7qJ/nBAly2tWY5hHp/skqn8s+ANhH1qun3bNcZF+KRBY9QAXugiyWbeTJ/+Ra+93mSj7emmMdYIIosuSHjEW2zjAzlFP8Ts7A5gXwRylhQUehNZQu2GoWZOi0zy59X9s8vkzzIh6P1A7BRKQknjo9enHk9St7W6+1SbIfOxQ27YwtBVIRKUr9Y7ct2oewoeKWrcPyzi8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9473bf9c-2fff-4a4c-702d-08df5a831ccc
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:12:08.1861
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QiBcg3VSZx5FsH3sUXGtYC2VEPbPaN6KasscPAe+UO37iDI+yTHZ6DROGPlrzpBgVUpljn4UerYXZPMt+R3eYwz7V4ZmDoVzhn/ou/QVojM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB441089
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 suspectscore=0 mlxscore=0 malwarescore=0 phishscore=0
 mlxlogscore=999 adultscore=0 lowpriorityscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150032
X-Proofpoint-GUID: WNs2AYQDj1-FXcwQitFwWehhqOfm-kx6
X-Authority-Analysis: v=2.4 cv=RMsmjIi+ c=1 sm=1 tr=0 ts=6b20f65a cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8
 a=xkN8coCbD8m2QDSCbk8A:9
X-Proofpoint-ORIG-GUID: WNs2AYQDj1-FXcwQitFwWehhqOfm-kx6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfXzkVhXKSPuQjf
 iQbj1ZDzVKiWHphpR5r0GT7sCIbilIBQJEQAWgLiAaoFj9pFqfRizsAmuZ5HsPBrOZIS+REvcWt
 ssq1bL605JDCgB3fVOmaE8BXNMKL0m7NXkdD9kayGLoa4/wOlYf/
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfXxDrHeyXwqTU4
 rC5FFosuOjQuk3WiBNgm4XsSXCN1/444fad5fGQHV6mVyfMk/GoeHZjdHW8MCO8a3EhjJwI79yV
 me0/TrjL0O6ERXsgXu98XSSqZHTlXZHKqiUSLr88pcLUWpFKuQiQXzstPuxc6H36iriBnCX4cRa
 2LbAy4ihAcwhyh1e45XAb/vrzmWxtgWd88MGhV6UOyS7X5KrVo6yIlkAP4rfnek87WIlOPBTGXl
 NlRvwK+Qv0f9dW5UxSmP8pzPH90jOheJPSZmmmhirJoVfZuqATl4emqQH0YEQK+RH5g/kjQei+t
 Xl5IvCqjTGLj9kiqIQTvFwF603BACCkoHDt5bNEaFZ58vgmDivXdDqb4mXakEydlYubTmDKfLJ/
 O4flL/Frp3iAM0S9zpyNQQZ4gYqhDA0lW6f9oiavKHL22Ms8aZsk7CMhE0IxQCzvJciN9vomqwp
 0aPfgZ8Dk2jzMdRQdvg==

From: Gregory Herrero <gregory.herrero@oracle.com>

Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
partition and dying one") moved partition cleanup to css_killed().
cpuset_css_killed() resets the partition and releases cpuset_mutex
before cgroup core sets CSS_DYING.

A write to cpuset.cpus.partition can acquire cpuset_mutex in that
window and promote the dying cpuset back to a partition root. The
offline callback no longer resets the partition, so its CPUs can
remain reserved after rmdir() returns.

Set a cpuset-private CS_DYING bit after the reset and before releasing
cpuset_mutex. Writers check it under the same mutex through
is_cpuset_online(). Recheck it under cpuset_mutex during hotplug, as
the traversal can select a cpuset before teardown and acquire the
mutex afterward.

OpenAI Codex assisted with the patch, changelog and race test.
Sashiko suggested tracking the dying state in cpuset's own flags.

Fixes: a22b3d54de94 ("cgroup/cpuset: Fix race between newly created partition and dying one")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
---
 kernel/cgroup/cpuset-internal.h | 3 ++-
 kernel/cgroup/cpuset.c          | 5 +++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index 1ba94ffaff9d..8e3f7b69897f 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -47,6 +47,7 @@ typedef enum {
 	CS_SCHED_LOAD_BALANCE,
 	CS_SPREAD_PAGE,
 	CS_SPREAD_SLAB,
+	CS_DYING,
 } cpuset_flagbits_t;
 
 /* The various types of files and directories in a cpuset file system */
@@ -218,7 +219,7 @@ static inline struct cpuset *parent_cs(struct cpuset *cs)
 /* convenient tests for these bits */
 static inline bool is_cpuset_online(struct cpuset *cs)
 {
-	return css_is_online(&cs->css) && !css_is_dying(&cs->css);
+	return !test_bit(CS_DYING, &cs->flags) && css_is_online(&cs->css);
 }
 
 static inline int is_cpu_exclusive(const struct cpuset *cs)
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 2ebc1b38cc0c..e4b1b010d252 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -3754,6 +3754,8 @@ static void cpuset_css_killed(struct cgroup_subsys_state *css)
 	/* Reset valid partition back to member */
 	if (is_partition_valid(cs))
 		update_prstate(cs, PRS_MEMBER);
+
+	set_bit(CS_DYING, &cs->flags);
 	cpuset_update_sd_hk_unlock();
 }
 
@@ -3996,6 +3998,9 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
 	struct cpuset *parent;
 
 	wait_attach_done_lock();
+	if (!is_cpuset_online(cs))
+		goto unlock;
+
 	parent = parent_cs(cs);
 	compute_effective_cpumask(&new_cpus, cs, parent);
 	compute_effective_nodemask(&new_mems, cs, parent);
-- 
2.56.1

