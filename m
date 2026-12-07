Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D561606A69E
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 17:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ee/yEfEO;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=B3XjEyOE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=91CFpMWMBA4/8tWbPxhLIPvsZRpAE5WpMswc3q8ZfFQ=; b=Ee/yEfEORcKUTQ
	k1eqkrvlsPBRP5tbHxJmVf4ISzJHY5+obwkK4e8rIZXCmnPN/l8plJSgLpMVakiUqCCTSFFzHD4uJ
	VQ6C+4rl4W4sUDAz4VmF88WSkOfbrChi0OdOEZxM5Dq8FaOCTaX2SZDCmLX1IMAKJ1pubpkdvwH2y
	6uWnTeKSutDyZaYN5ysX0YlJe3RIgSIyzLsTnwDB3Jm7HPR+bXY6iO24J+JPqpqy4X07dyI8y7DJb
	YRoBR+a7JLKizJPcCMdWUF/I+6zX44Dpc4zFIH/PInBARvUSLxMviIl3pKXMMSKmESL/AK0ltAAU/
	AKJLh3G3ee6mZMmY+kyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacvS-00000006mzC-0KhZ;
	Mon, 07 Dec 2026 17:54:58 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacvN-00000006muv-1QNR
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 17:54:55 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUrVs2647440;
	Mon, 7 Dec 2026 17:54:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=91CFpMWMBA4/8tWbP
	xhLIPvsZRpAE5WpMswc3q8ZfFQ=; b=B3XjEyOE5cGSgnrBvpexb4/yJMTuWDQ63
	baplWPn2vANQ2thDeM2shotvA9FA6/ySPS+KbTGlLC3Hyy3E1jg/j6i6Ua49lBZn
	tVDM+9jYuXhLSGq7en0V+3WbAym63P/TRtqwHyDDz4koA1Dq16u7uCYVmzGvHM/I
	uTAOOVPHuJd8Q7skqeMK8Lpsom0LWmNzGOoZnToh3+CFPfw/sg3dAW2xDNZbh3rq
	TmHXm5Yusf3oUIOeJ89wD7CE+yl7gTguTzTtW5lIy3a0rnoD0IffVW7LUT7KsuSV
	sSGYAJYpymZnyDybeOwihcczDY7mPwvPM/5DJcnKq12fn6WJhBWTg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92ca57m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:40 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYHvX2684338;
	Mon, 7 Dec 2026 17:54:40 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxppga7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7HscUp60621166
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:54:39 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A42F85805D;
	Mon,  7 Dec 2026 17:54:38 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A66E05806D;
	Mon,  7 Dec 2026 17:54:35 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:54:35 +0000 (GMT)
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
Subject: [PATCH v2 3/8] s390/kexec: Pass crashkernel CMA ranges to the kdump kernel
Date: Mon,  7 Dec 2026 18:54:19 +0100
Message-ID: <20261207175424.3406224-4-zaslonko@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16f2e0 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=XvEJYhg04x5BklFTpm8A:9
X-Proofpoint-ORIG-GUID: s2yimuZZxeeLduG88tooa1Nv-AdF5Ntr
X-Proofpoint-GUID: s2yimuZZxeeLduG88tooa1Nv-AdF5Ntr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX5hcjRu2hd/Rq
 b2EDnzKBSleA8FIdTpjucUKKvufPWv5lfBepW6s8+K7P3Cvto5CZZag6dLVsIf0Ygf+6eP7NOJA
 BCHieLqEZmcBoUs4KeRwzyGetvtt6iM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfXx7j1OYZrY8F/
 lpW3MtS6GQBzrMcc67mlYieUg8MqW5hue1Rn1WCYADQrLfKrI4jF83T2qynI0rfwXxOAlI25egM
 d7/BbhFnqLRNaj5JaxYqFWb7PesUfkfrs1nUPC3yKSBAlWE36rLnhdN4ZIAT2mYFR9Xz/MoyUIq
 5CRTnWXA6LF9GW5iJFfj1bE5LYUxiA66ZpN4Q4BKlK5BqUltsfHv0AaI6l9+vWNrCha+ZN9CeFu
 EfgjKrgI0gY27IvZY2aM0JV+crj2827dBnGXKsIYmPKuJcx56cWpYmOxQoMmIP+Yg59hEFDGMjE
 uwm7RTdFcDc0SMAccnImD0TBeaAN28g9vDTgmdzG4VxJ0WaL2LRt10bQ5qRofdGFzc+waTxLRU2
 VlJnTHUpEzEc2EaTFV4j8DwlBPcz/87q+DFH88bePLPk52DEvs3px9pBIBbxg7oPl2vZhiJNldm
 GS2rGLqWspkwiQSeWwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_095453_516611_1CA6E50D 
X-CRM114-Status: GOOD (  21.10  )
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

Store the crashkernel CMA ranges in the parmarea of the kdump kernel,
next to oldmem_base and oldmem_size, when it is loaded with
kexec_file_load().

The ranges use 64 of the 72 bytes of pad1, which is enough for the four
ranges the generic code provides at most. Unused entries are zero. Older
kernels ignore pad1 and kernel images have it zeroed, so old and new
kernels still work together.

The kdump kernel expects the ranges in ascending order. The generic code
does not guarantee that, as reused hugetlb CMA ranges are added before
dedicated ones. Sort a copy of the ranges, so the order in
/sys/kernel/kexec_crash_cma_ranges does not change.

For kexec_load(), kexec-tools would have to fill in the ranges. It can
read them from /sys/kernel/kexec_crash_cma_ranges and has to sort them.

Co-developed-by: Vasily Gorbik <gor@linux.ibm.com>
Signed-off-by: Vasily Gorbik <gor@linux.ibm.com>
Signed-off-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
---
 arch/s390/include/asm/setup.h         |  9 ++++++++-
 arch/s390/kernel/machine_kexec_file.c | 10 ++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/arch/s390/include/asm/setup.h b/arch/s390/include/asm/setup.h
index cbf60ade741d..7e992f3953b1 100644
--- a/arch/s390/include/asm/setup.h
+++ b/arch/s390/include/asm/setup.h
@@ -23,12 +23,18 @@
 #define STARTUP_KDUMP_OFFSET	0x10010
 
 #define LEGACY_COMMAND_LINE_SIZE	896
+#define CRASHK_CMA_ENTRIES	4
 
 #ifndef __ASSEMBLER__
 
 #include <asm/lowcore.h>
 #include <asm/types.h>
 
+struct crashk_cma_range {
+	unsigned long start;
+	unsigned long size;
+};
+
 struct parmarea {
 	unsigned long ipl_device;			/* 0x10400 */
 	unsigned long initrd_start;			/* 0x10408 */
@@ -37,7 +43,8 @@ struct parmarea {
 	unsigned long oldmem_size;			/* 0x10420 */
 	unsigned long kernel_version;			/* 0x10428 */
 	unsigned long max_command_line_size;		/* 0x10430 */
-	char pad1[0x10480-0x10438];			/* 0x10438 - 0x10480 */
+	struct crashk_cma_range crashk_cma[CRASHK_CMA_ENTRIES]; /* 0x10438 - 0x10478 */
+	char pad1[0x10480-0x10478];			/* 0x10478 - 0x10480 */
 	char command_line[COMMAND_LINE_SIZE];		/* 0x10480 */
 };
 
diff --git a/arch/s390/kernel/machine_kexec_file.c b/arch/s390/kernel/machine_kexec_file.c
index 6f0852d5a3a9..f071fe3238b8 100644
--- a/arch/s390/kernel/machine_kexec_file.c
+++ b/arch/s390/kernel/machine_kexec_file.c
@@ -280,8 +280,18 @@ void *kexec_file_add_components(struct kimage *image,
 
 #ifdef CONFIG_CRASH_DUMP
 	if (image->type == KEXEC_TYPE_CRASH) {
+		struct range cma[CRASHK_CMA_RANGES_MAX];
+
 		data.parm->oldmem_base = crashk_res.start;
 		data.parm->oldmem_size = crashk_res.end - crashk_res.start + 1;
+		BUILD_BUG_ON(ARRAY_SIZE(data.parm->crashk_cma) < CRASHK_CMA_RANGES_MAX);
+		/* the kdump kernel expects the ranges in ascending order */
+		memcpy(cma, crashk_cma_ranges, crashk_cma_cnt * sizeof(cma[0]));
+		sort_range(cma, crashk_cma_cnt);
+		for (int i = 0; i < crashk_cma_cnt; i++) {
+			data.parm->crashk_cma[i].start = cma[i].start;
+			data.parm->crashk_cma[i].size = range_len(&cma[i]);
+		}
 	}
 #endif
 
-- 
2.55.0


