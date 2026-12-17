Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540517;
	b=36CZlXdmMvu8iMhVY0ZUq9sEu3b1sngcqfXVsSrcvyMf4fGrX7O+v4MNG+qfLW5r+oRe
	 T7he/JFCKkzGtFyQmN+1SxHGH2WfeTEeV32wIckuy1s+40SwVZy0NYXSzDuJP+u5l8rCm
	 x1Z4KX8CLsFtuXcOZAz5bTfptyDx3xKBZ7KFApvxRr5U5WvUgFH3heXDuYbS+tUj18Tcx
	 +PgDyL4PaCYMj/iQRmPrOmTRRa9Dj5CQv79QUh6hxOy1bDD8IynuunOzNPErZ8Rehzi3l
	 nEi2wFuZ0rM5PrYeUevHs1DfBvbL2VALpMcLUEc5QwN/TrfL7UYY8eRT36vyRoGVhtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540517;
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
	bh=vEgro0webXGXwsAoCItoSx+i+N/qW1h0wUmnJ3HdZzU=;
	b=H4NKOFMZeEXMS56SnEndcQZunJFPKL17g7WuXX2joI1hh5sX1mvfxDN1Vq5OUPFAtIlC
	 iHUEEipyF0BjS0vgALODNL1ldKraQ6gBOaSgrFeGdOjOekgJWTcWNFMeCHrl1KsYdUrfl
	 Hs4zehhkOLTPzG/YkxbPUKsqYVfjxT4bpTgIbdkL8MQP39iUpOIgYfC5mBqb6eoxoCvqt
	 M9S57RPPD+jqzLGM1BocoGfwMDniIIVbLYaef+u9cmFdUfFKlIIRRacUfFum3sxhM9rUJ
	 Jbfcf09t3arhwqxcGBvsVwFmOjqhxSgHvvH36GaKDFSexoBl9gvC4w/XOOHUL6ilYEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=AoTuYCjp;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=q1TS3UUL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0691606A329
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 20:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0691606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=AoTuYCjp;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=q1TS3UUL
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCWtjS3623026;
	Thu, 17 Dec 2026 20:48:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=vEgro0webXGXwsAoCItoSx+i+N/qW1h0wUmnJ3HdZzU=; b=
	AoTuYCjpfoh4JWuxWK4G4rIeGFuSmAbg5/1ANToav1J7/T5+crhSQ6QdfuSAsBJY
	DmBDkfZF0axQ3E886aYyb3WNxI1SoDtkKmbzonIvcYbJP0ayfprVISXStDH4XijB
	cj6uiTe2HwXmBTDDhBdYYYxb9J6Oxw1je3T5nSzbQfQmAUa3szdZQoaMVet52wYU
	Bqq8lotZhDERDILVGvRcU/ITMVXASjgnFSwll7TebIQ6ce4Zrs6MlhadxI0INaFr
	bXo2hQIDhHseAyF+xIEkomJZHL/x1+0JdljBPoNf3ZFP0XpwEv/FtdOZgpS/iAlz
	ar+1JoSLo9LuvqA+KVq+4w==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu8xd8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 20:48:08 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJd1PF3190150;
	Thu, 17 Dec 2026 20:48:08 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011054.outbound.protection.outlook.com [52.101.52.54])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jmnd5khm4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 20:48:08 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GedahYulTg8YUlxS/NL8xf1ct+NO6IP5Vx3ytdNHXrW14kipFYfxttAiJD4Fi9emM05bZ0YvHc0jVthoSus+O3fHvzFKuFho4J+jZatGG/XZ3TiKpawcz045vq4y3mmlWacXIAIf9d7CVpd6oDjuZ8kMuuybjzW2hu0pWdIq1AwvkO+xYk+wLiFR3Hd01FswfX83+pVUNbkQpcIJj8NDKAB3FIo3ssyEeswXKmOG/XFJstdJtfBmNcSZXnK1mWHJe/gx4eEKJdRCOAqyL4XK3E4P+3zD/onlU2NxJiwbkmbnlYR7Dzev/hWZangGG1jJnPLitXAaD+GMPsfTOtoxOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vEgro0webXGXwsAoCItoSx+i+N/qW1h0wUmnJ3HdZzU=;
 b=RU6xaU7gpn4Dp4n2XSE1Nga7o5YlU1lyyEv5x4+asVxd2BGqy/qEuMEhPz3KqHhq5IpP9O9LxWptrJ1s27LGUMbfUBqT0xg9bHrVoTxI3m0rCPdOVOIk0x9UkEW+zfFTkNPVR/x945228Q1l2WT24x9DeiahPLTeReG/dUs4UGWoTZNNC6aRGYXZApMr5Doimgel/YI6PtDmXPfUKbum5QMDvtFVEDFylQ385AQ7rxnCLHeFX3TKGATTx+GGljLrvf9kMHgNFx7//J+cgxQevbfWGPysO3ngiUo7Amb+qhdznQJfwxz+B6voir0svJCp5lnD6PznEd/oYasCG3gfHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vEgro0webXGXwsAoCItoSx+i+N/qW1h0wUmnJ3HdZzU=;
 b=q1TS3UULb7bFOMkMvyTx8Sf97TSnur6XGoIm2gPu0Yxw0sO4OzRbIS/qm+LtB+jZXiWcfQkg2Vq4Mo53OjPc2v7QZnWJ+VUjEhyCefLeAnPi6Hli8u9Ecl6CzK1emu5/DXrLK8ehX8Hrd9sXc0nNo4e/DgKzWPHfcq1vRmvPiN0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by IA3PR10MB8345.namprd10.prod.outlook.com (2603:10b6:208:577::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 20:48:01 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:48:01 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH v3 2/2] cgroup/cpuset: Serialize partition reset against writers
Date: Thu, 17 Dec 2026 21:47:47 +0100
Message-ID: <20261217204753.53696-2-gregory.herrero@oracle.com>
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
X-MS-Office365-Filtering-Correlation-Id: da74981e-b134-4b9a-0433-08df5c7f0a0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|261022105027099003|10067099003|261102123227099003|261009223027099003|261021123027099003|261028144727099003|261021121427099003|261026121527099003|261022075727099003|261026140227099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	gSpPp/061+FyPLY3frLYTYbFDWvIduRTPOUrMFe/8LUH8VK7PpGs518m5CB4c9s5OXInFZcQiZeDTRv5/cq9RmZhpP96h5Auo4qTON/t4lWUgIVBIfy0YlgP1eHycmkYEqHEZQrBy+8C0qgcfVtilCqrRUFbBiGnc+m4WD5ZZfcx3DVXvJ4gHR8uLA1u5nkYU2MSdAOAGeM4AAFOoE/Bl3OnhIqVmZVuUGFx1hVKcUyMd5pew7Zx+ZwYb0Cf6b06Tj+LVIBG03NFq+8c6yfULL+PFGWEfOdJFlXoCMj7RdGQxgGdyY6K6zpPexw345bn6OM+Uvi7epvfrAsPRzXaPITvy9OkfYOCvTDH4JoLu01DlmNxg7y8Cx774XgcPIBMw3hUi8FmTSiX9K85NaqQqaRUCluzF7+6KdnczWptet0KPddfEvc6Geh+oJkuMnBEm55TZQyPV4DaPFXZntCJ99YhiJ9q3aOKN9l3cs3bD28R8U9CjBx3edmGr7xoWppmau5onjEl+LAet53UjsAzZahATJsL6/VaYKYcRZIS08nIW6y+D3zSxKjoPZ3X6e7t8WulsRAdMQaJNWu5OCTbNbeH1MTBGBlJvkLPq0l9eWgMI8C5/iTTOm4Z4R1zDuHjHP53rkWUPezeYdhrfHy5Kj0jeKuQsQwWJxOel2U4GbI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(261022105027099003)(10067099003)(261102123227099003)(261009223027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022075727099003)(261026140227099003)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7dhC83Ls/+3RIsrTOktv7HJLgfm9D2PQrGPwjfcIHWYyhVk14SED6IfWz+Np?=
 =?us-ascii?Q?gvY1mrEYxngFNrePDEgachE0m4esnnZjrApKR0+5trln+sWE+oLfOU49UezY?=
 =?us-ascii?Q?jkoutvhGruBAYv52P49pTLAkdCPkulbKNTrgzsBJOzzHrypI743HcwHDCvKh?=
 =?us-ascii?Q?y+XTWtk+ntWQwBqkhBVHmA0gj7y5oyNxhK5Nipr6mo5vq3a0ndJAObaXgyw3?=
 =?us-ascii?Q?QOSEwBb4NJZbJkjnwTa8yx0wBiFcmZiv4VlpSjQzfvLZcWBDr7Jbq5HLAh8F?=
 =?us-ascii?Q?lCdObV80/CBnIbjzNqYB4G4VFN2lcvxhj+nttkl0idq2EwPYnpmfMBQMJAtq?=
 =?us-ascii?Q?32VqTZhf7chOATzDkxtSssUDT6ivzkYtTjErSvmOLgUfvc+zL1UdKi5AvLJq?=
 =?us-ascii?Q?z2Tg0hrdyKh1QabNmUiQl1gC1De6av+RszyADsu/Vj3//t6HlPw9/JzhKLfo?=
 =?us-ascii?Q?rouXPpETBDt3uz7lvnkIlH+GL5caEOABhnPwzlwuaiy9g/DuF7V5++dFAzxO?=
 =?us-ascii?Q?NMvQB8hGvwBKvkutJJ/uvMqok4JvkCIYMx/IEMTjOsPNVfDJ5jEF7d9W5rwK?=
 =?us-ascii?Q?JOwbkG0OEwSOiAyDQmfVaBhejL10RfwY+NBrKSMYbtlxXkBPFFRPYqzFwkPq?=
 =?us-ascii?Q?A58ZO7w+IUgd3GY84gVagfluzEvgOvUTuVShJcvCksvUnSx3G9aLBCJ7b55k?=
 =?us-ascii?Q?zaRWKT3ncU194sUaDTdDqjhms+2ZoqfIwkByH//o8IgQGVwbEcTyKTwuM6xM?=
 =?us-ascii?Q?b04aJDuHb7FCltboLm1zgEw5y1lsvqPs+YpzHlTCt5GUwA8rH71Go/ogOwsv?=
 =?us-ascii?Q?vRWmlXFd1ErmJCyOCNgkTQ/AI0gbz5QU3FbYEccwdKA0oyuB4LwNBYKkWSHM?=
 =?us-ascii?Q?oaJoK1mpvUNbfivNlxfRIsqGwytMLp8Jgs0g/gaZy2WjI2yBfos9n0dyxvU8?=
 =?us-ascii?Q?G1zKoN1FbbuQINpzmp2ySCRGTwD9Fni80ta/2wTEgGp2XJGAx68raicSQGV3?=
 =?us-ascii?Q?zq2UGws54ITksHar5HNgXzViBthf2u76NmREC+6yxPtzeUvIfWffXdq1rQ+4?=
 =?us-ascii?Q?y0IelwgT7bS0bxGbIDLIl8eXjgAEA/JXNcyt+xWHjRKTHo210xj2YUHxQxQz?=
 =?us-ascii?Q?yUh5+MKvzeY5jgzyahj6oKfcs/+9yl/XJpPEygxAL1qzvnIiyB61tWANQIB3?=
 =?us-ascii?Q?bDR/p4fBLbgrgMnaqOOqzyWHKitbcawJiBKPRwCyK5fEYORfjxDq0xdbOPuj?=
 =?us-ascii?Q?Vf7GMcRwaU8pAAg+nzHyYmV96E8MRPaFgyrufgQsWKr2N1jO1844PI5u626a?=
 =?us-ascii?Q?WtIGTxiAWei323eKzFWbYPCORzv4qqP1gmaDImwhapE3CsUGKP8UyBnJ+kmu?=
 =?us-ascii?Q?pvEp/OJVwXIW28LgLnR3m04tkCMTYhzg3wpmBE4FM5fO64pDlbG9TcX9aljS?=
 =?us-ascii?Q?NecxNFV+VJJ+YeZi+sFuXBuMZiXrOUySEz2oqwFs/2yiLk1AXmg7HCLnjP8U?=
 =?us-ascii?Q?oD/vIQxUAGdH9bDifAPU8vDGDER2aTt7Yumw4HgDHPs80IA8XOtjxLfQ2+6C?=
 =?us-ascii?Q?zMQNuI91W5on2bRQRKotMJVZav7mW1XHxglZHarXqcnRrUr7UhmoTWlP5e51?=
 =?us-ascii?Q?14qUmixm3k/4OYV4ToZGXI21IPeMA8uXbYyKnxhSYqHdN0VEdRnxGJo6bd0Z?=
 =?us-ascii?Q?tobTidqpEOic3mkOrsTn5ZxdWflpC8UDZ+7MfYK9m5oetp0k74jEchhcybdg?=
 =?us-ascii?Q?wmGymMBOvYORzNwJXc1xy8xAfym6HXU=3D?=
X-Exchange-RoutingPolicyChecked:
	eebVDMa6vxqYv3N1nlp/xrrJXwxe+XUCPEQCROIn+7XigDnMaoQeJijgYDbffH8dteVTekK8bRJwNGHp3C0MYUP81koTfCfKuxZ2hqGCVBEEAe1sKC4mVruFKMHR/2l2mWpj6cL3fqXTxfSvFwo44hGdEwSs90GncJTflWqVqC8WXcsZRPEj4117Q3LERvYlsky29cEjD29jeB2oAvD1OeqasQojLC1IR+w1Oi1Vz3+ftqXm3EcEK9p0dTcWf7UpZmc1uH5GKFlJssWjvdJ9BgBn6zOT5LYnW2EhVizxUIqaFUyC4BhVx9q5S1NcjjP6mc0o05t5cqOdiY3GTXoong==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Mkv3AHC8faVlcdoeLqby1q7XNo2AlQgUmymriUiHJ+mzNPjhu44D9v5pexCGhRDck0UP9GmMeFoRzi+Z5IirEPWM6638I2vzPwp+N6X5h2sAt9cyE6fROlq+5Va03ETIZ/DzupjnZOBjWt2JGU81N3J10IzmqBGfJH4zL5kKBxeiL7Y47QmAUTe6nV7DC8IB6JVQUJNPXGlv/QnRfX/Y30Hwtw4Yqr8eUv8r6eDliRvIXGp3/I7gxnU8JgSN53GCnhrq8VhpphwcSIhfGiQaAQk3fBRR6BvDB/3Kqzmo9kRQmU/abAS2DqD5IZV8VILtfJAux392Pb75Ps+HMIi+4TxX6EsfidbjhsxMHuyUu/VhMjhwHvRbXLTXMLuxw1AV6Y4Cjgur59rhm4NFl6y+9klv9TuzqoFXqBPDYWtaCuLO9dAJLsr2FUVnKDkbkJP/kJVvT13WandF7wg1Hq8ORS7IJSyfqd86NKlajYD719jEMwQFN9gElLcvAKTN1Vq9h4SKjUHMhmAycYdJwnjK72O5Z3xr/rqFq+crbN3ZxrAguF3DXPVA63ymRXBlpxHQhh7Cz/ZJm4PO2G2trj5F0ZF1QS1DcYCVeO1E5ZaRZnU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da74981e-b134-4b9a-0433-08df5c7f0a0f
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:48:01.1524
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VKvRih4YnVUUnYQTE82cjc5zYcEcm9p41EeN7tW45EmNAOiT1ijCsYfUtJQGqIs+fg1EEFffhtJcq2h/+Q9JNFTUViLm8cDsJQwDsk2XhGA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8345
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 mlxscore=0
 malwarescore=0 mlxlogscore=999 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170082
X-Proofpoint-ORIG-GUID: C0vZ-BNk4H83UYI04LOhQuPogEsRcrW-
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b244a89 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8
 a=xkN8coCbD8m2QDSCbk8A:9 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX/Mf6cQLp6NjK
 thVoRXyOf6E7Sk9EU6E+ho4hTZc+PLsgZ5YuicTRc1C4TbnOZwjN0Btz4X1szBB8aVSfNtwVSuH
 7rEMYdwG3GVpvwJTyMWhGT150yuPSr+mcEBaM/4FhPAjExp38yg9R0FGSB+b2hPA0dMmF8SLeDU
 Xk8xht6C6DzO5+hSNPhgcRca4RTPqe+D3OtJkMODqZgqAA1NHKVrCzNQUCc+NgMgKYUobeOenH6
 gI6h47/HuN8LXfKZtIxg3MGf6S+jjU7ZwWTQ5aetmIdZ1I+68hI7re2fEKbUGh6RKSykJBTp58M
 DJUAwg+ADVPK1JyOMiCi+L3sa+vCX7gWwImhJMhia9s0348qWRMcB1wnq5hT2+GanrPLgCqxJIo
 heHG8tZF2jWfg8LUO82DPsfHs60XesqU6GMzxF+1sBoBpN25mDP+heEFIvs2enmdGL1K9R+6wJJ
 RPQQPdj21vHElXQ5QKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX+1w8IVgjxLCd
 pOSFaSGAe5JbLLWfJCRpxABIoI8M6SYG870ryfBer93o0h9q7vEp8xUy9qPpltE44vVxw9ChJHL
 BYkQfpXFfyHVCEKWYaQ+glmv/vdKaG0Eqh/qfq/VayN52THsVeni
X-Proofpoint-GUID: C0vZ-BNk4H83UYI04LOhQuPogEsRcrW-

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
Reviewed-by: Waiman Long <longman@redhat.com>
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
index 3396aaba7e30..a2f7e4c40ea9 100644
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
 
@@ -3995,6 +3997,9 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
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

