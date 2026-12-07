Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDA5606A31D
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 17:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zo2XtfXY;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MNyRsWcR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dsiAV3VDCNMXqVUqIWOqqoQJgGwIQ2tXAytZMtMLVXs=; b=Zo2XtfXYBGNJZw
	7//PqkETOG4MQXi2HS8IipNKK7ION7+xeZCAIPMuhSpwb0KUHg49Rw1ASmYVxbDhHVGcCsIh4A0v9
	Ri3UdYpOUguoTTDEq09AVpckDCrSVsdbfLM8AntqEYpeYeChbAiUBAEG49nhSHkSOUcj0bnEpw7n+
	zk7EsuItVBiWIE0BeBOYZNRzCo0LQixpeRGbSsFwER6u3jhqfvh2DoFQbiJ9NibmMpwCp5mLhsrD2
	QVyYkcNiRbnqJVbd5IBrte2zk/e/KiX94NtzpJgc+U5zi5deXUyuLYbkXDPGZcvjYjja8pNDZUDfq
	KuUC5U46RJH+qgRpX/qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacvO-00000006mvX-0NQ9;
	Mon, 07 Dec 2026 17:54:54 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacvJ-00000006msv-3YM0
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 17:54:53 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUmVs1381544;
	Mon, 7 Dec 2026 17:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=dsiAV3VDCNMXqVUqI
	WOqqoQJgGwIQ2tXAytZMtMLVXs=; b=MNyRsWcRFoCBIDGFm9hWiuieF8b7za+Qi
	UEuepVtg7qUB6vszzyc4U5WliNLAVHEfQ4KxFqlw67mB3tF2RWpKmpbOvzhh9IDh
	83tDl0OPkhW8929EpP69xJ9tzshrXUaNzV8OsJUg3x8EISHrBjcC/xIqVMCtFllq
	WoPMhD20KvOKNWxB94RWUoorTaoNM52J9gtFIFk7CUuf2JNng6lE2FXOD/SkHDF4
	2FgPUgw9XPl6j26biYKD2BYgeeOVSKV8Aybi4Qz697RvhSnm5SmoyusxHOsmdS1I
	QsWuYqRxhpMPgwUTz0RVAM936hYddMLvA3iECm5BjNCBbdKo1wyaQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7f9rd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:37 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYTkr3880355;
	Mon, 7 Dec 2026 17:54:36 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh68wd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:36 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7HsZGY30343764
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:54:35 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4F35358066;
	Mon,  7 Dec 2026 17:54:35 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50D555805D;
	Mon,  7 Dec 2026 17:54:32 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:54:32 +0000 (GMT)
From: Mikhail Zaslonko <zaslonko@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Ilya Leoshkevich <iii@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>, Jiri Bohac <jbohac@suse.cz>,
        Jonathan Corbet <corbet@lwn.net>, Usama Arif <usama.arif@linux.dev>,
        linux-s390@vger.kernel.org, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/8] s390/kdump: Reserve crashkernel CMA memory
Date: Mon,  7 Dec 2026 18:54:18 +0100
Message-ID: <20261207175424.3406224-3-zaslonko@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfXx6R+cuJje2Cu
 687quou79Fc3SstEyPthk9wMF88MuBDZjJt9zcHFBuMpXYfMxiQs7Df33pOX2D8/Z7CCcJII/MQ
 BdgTmHUeeExtAjDf9XQC6Dg2y6eOiYG9mJgmJYSFv2yKfXICH81YdQO4Tyi6KpSUGbmGIiIClnn
 nhhCgD2rjCqaqcW8Hs9ejTR+wHJQ4GPYpCo7bBiNz1rJBoSZYcpuasbmMuW6KboWHruLf34smb7
 B+TszK1yoVbXqURAf1PRrx/duUosDkHmn0tYk8KLY1hL7RgrJqQ5Y9oUlB8QFnFi3A25Q9NyTCH
 OALRYtAdxrafL64LhWeNm0sKNi0BeUWOGFXWaDzxyUZHKxEb+/X+kwFA6qcSAEZ8/I33u3Wa7YH
 evjOdNs0KFl3I/BUfGpAZ87uNSMKDFat68SZQbG57MD5vfjEzki6LiFX7B/oPO2GLTImbNRFHpm
 doaVa6WRKH2aO57idvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX3We1wMH/rtyJ
 n2rLhuJhc2G2K2+9k0Ii2r0IJ8M3d3tbrxp8HBhbBcZnfKMft8YpTdctiqlezdPG7ZQ/7JvmFbo
 S/t1YmeSumpF2GKrRK+j9hYnzYkitoY=
X-Proofpoint-GUID: 1-lquPf_RyXa5E7ITDS7MS4QsEh_5nqB
X-Proofpoint-ORIG-GUID: 1-lquPf_RyXa5E7ITDS7MS4QsEh_5nqB
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b16f2dd cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=J6rJnp0CUSF8FWxXyooA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_095450_007920_97C82297 
X-CRM114-Status: GOOD (  15.98  )
X-Spam-Score: -2.6 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Parse the ",cma" suffix of crashkernel= and hand the size to the generic
code with crashkernel_cma_set_size(). The CMA areas are then reserved
by reserve_crashkernel_cma() in mm_core_init_early(), reusing hugetlb
CMA memory where available. A kdump kernel does not reserve any, it uses
the CMA memory of the crashed kernel instead.

Signed-off-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
---
 arch/s390/kernel/setup.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kernel/setup.c b/arch/s390/kernel/setup.c
index b60284328fe3..b330facc01f3 100644
--- a/arch/s390/kernel/setup.c
+++ b/arch/s390/kernel/setup.c
@@ -598,12 +598,12 @@ static void __init reserve_pgtables(void)
 static void __init reserve_crashkernel(void)
 {
 #ifdef CONFIG_CRASH_DUMP
-	unsigned long long crash_base, crash_size;
+	unsigned long long crash_base, crash_size, cma_size = 0;
 	phys_addr_t low, high;
 	int rc;
 
 	rc = parse_crashkernel(boot_command_line, ident_map_size,
-			       &crash_size, &crash_base, NULL, NULL, NULL);
+			       &crash_size, &crash_base, NULL, &cma_size, NULL);
 
 	crash_base = ALIGN(crash_base, KEXEC_CRASH_MEM_ALIGN);
 	crash_size = ALIGN(crash_size, KEXEC_CRASH_MEM_ALIGN);
@@ -658,6 +658,13 @@ static void __init reserve_crashkernel(void)
 		crash_size >> 20, crash_base >> 20,
 		(unsigned long)memblock.memory.total_size >> 20);
 	os_info_crashkernel_add(crash_base, crash_size);
+
+	/*
+	 * A kdump kernel is handed the CMA ranges of the crashed kernel
+	 * instead of reserving its own.
+	 */
+	if (!oldmem_data.start)
+		crashkernel_cma_set_size(cma_size);
 #endif
 }
 
-- 
2.55.0


