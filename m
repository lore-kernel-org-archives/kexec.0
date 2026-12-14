Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA24606A32C
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TSnnq1Jl;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LfgKHGoN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d4+5ClayPfVuhuTUZ4eVdVBwRKQMbMVgyG5vPDdR1yo=; b=TSnnq1Jl5JsWwv
	qxy6eECFLRw2r0KQnHV7GaXWuxhZ+tbNSzG+dgbmbLTDOjnbbKGxtI9XV1SR//oZPTcMvAKLXIZEZ
	zoVWsmwymDuSyc3qdhqgeIGKsYTMpahmss0XArVro1rx5ZrEhzx3ygML4I5E62AIPtPoZgp1I3NjL
	2BaZQ5svbLhO+piim2Bev7OeTACBVYnsFHHgQxEtsp92yssjlcmkgXyX7cS9sSVtQ0wjo3EPfV3Dy
	0Jw7oSdqfOFWTQyGJYsWZLBbGma1pFq//PBX9LsX8lmPf+rr9LM58OP9WBbtk1tzmXsv6JAZ6JjgB
	rs+u0X9+ZzjBbwDxdXXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Y4-00000006iSU-1TWh;
	Mon, 14 Dec 2026 08:36:44 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Y1-00000006iR8-3Jb2
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 08:36:42 +0000
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UPFC1042499;
	Mon, 14 Dec 2026 08:36:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=d4+5ClayPfVuhuTUZ
	4eVdVBwRKQMbMVgyG5vPDdR1yo=; b=LfgKHGoNiKO7s0iiPqCpJ6i5XmvRjKCUR
	1pnHgLu92QaVPCSFjWYBSP0wruWk0sTlaC8KtvhdakH5AURgFIEB8r86oMzoGiZ6
	Twat5v51WThoEs6nbNq7HW6DCfN3BWxYJXRepbqvupetjqH5otxRZapZ5mJF3Wo0
	oIGfQ8v2NCYjoUMmQsSGTr2yH4WMa06H5ACJS+orjikePir3RJ1CHX+uSTbaYqSF
	EyAQ56sytDkKCpSaQnk2U52EzDCQL6xsofiGSaA39r3VZOvB0NLldimFyvwtkm8B
	IE5VJ3H4Wmq9F6RVwCkT3fsLz+MqrqFMDkQV+2kFooSm0pwF9cOvQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpcqnd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:36:27 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YV4d2009454;
	Mon, 14 Dec 2026 08:36:26 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjm5eh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:36:26 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE8aOcl5636856
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 08:36:25 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B65DA5805A;
	Mon, 14 Dec 2026 08:36:24 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4269658056;
	Mon, 14 Dec 2026 08:36:17 +0000 (GMT)
Received: from li-4f5ba44c-27d4-11b2-a85c-a08f5b49eada.ibm.com.com (unknown [9.43.92.98])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 08:36:16 +0000 (GMT)
From: Sourabh Jain <sourabhjain@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
        hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com,
        venkat88@linux.ibm.com, stable@vger.kernel.org, haren@linux.ibm.com,
        kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org,
        akpm@linux-foundation.org, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH v4 3/4] powerpc/kdump: consider high crashkernel memory if enabled
Date: Mon, 14 Dec 2026 14:05:42 +0530
Message-ID: <20261214083544.156366-4-sourabhjain@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
References: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: jI68SgxR-G83ph6O86pigmAG3k5vL1vB
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1faa8b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=5drhEcaFPg1l9RF2bN8A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfXw4Y7dEIL3f8c
 jM1E/V/gQRm2dPy6AxOlpTlNorkXTNzFB3lekFnUr5YyQA3vPCf8D/7z982iXqCY1x/TwZI/t3Z
 dv3VsmS607zKHlUujyeO2eOZWrS03pE=
X-Proofpoint-ORIG-GUID: Uvhf18JN53Z_XZJH5Oh_E_LJS5rbyhYJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX+GhAVD5Mvrbs
 nxbNGyRmgicW1S6+hm1rQmLjSF4D118IhJ3vlkSha6mpspM7HqmFBTlb9Bvhs18PNofvMBExSpT
 pAgntz4wa8+36xu/gWNPEjAHMCjJKfJtG+6EWPAEiLUCW7YXKIe54wsPmOhIL9/f4m8KKXR8kcm
 jdx7Cg3TfHiSZIvV8J6d9aPrqKNYYvktNNxc7A04uYVKJIdHQNRFiCI4ngvAXgGnEeTGoJAuZ+M
 n1K/fQxmVUn+kPSD72mKf7IHbjiPYbMCbC5jRGWX6nS6lbco66WBAq/ExGcnxhie4EAptsKtr6G
 e7PgK3gY3YYXqAZIQVaK6yGXNBQLhe7BhHQLux9JS2zX7n/2oO7Yh/zWMlyknAqmaqmbxl/X0uI
 MT6QfvXINuEFnojitlitWX8k/C1bd7m3klMb1ScM/ECXQQdt0yz6nVN442s0BTOScrzRGctNXiK
 1G+jHnDOZc20MJNQXYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_003641_838492_5D6D49D5 
X-CRM114-Status: GOOD (  20.12  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The next patch adds high crashkernel reservation support on powerpc, so
kdump setup is updated to handle high crashkernel while loading the kdump
kernel.

With high crashkernel reservation, the crashkernel is split into two
regions: low crashkernel and high crashkernel. To ensure kdump loads
properly with the split reservation, the following changes are made:

 - Load the kdump image in high memory if enabled
 - Include both low and high crashkernel regions in usable memory
   ranges for the kdump kernel
 - Exclude both low and high crashkernel regions from crashkernel memory
  to prevent them from being exported through /proc/vmcore

Signed-off-by: Sourabh Jain <sourabhjain@linux.ibm.com>
---
 arch/powerpc/kexec/elf_64.c       | 10 +++++++---
 arch/powerpc/kexec/file_load_64.c |  5 +++--
 arch/powerpc/kexec/ranges.c       | 22 +++++++++++++++++-----
 3 files changed, 27 insertions(+), 10 deletions(-)

diff --git a/arch/powerpc/kexec/elf_64.c b/arch/powerpc/kexec/elf_64.c
index d9a466cd602e..d9a9a9c0cd85 100644
--- a/arch/powerpc/kexec/elf_64.c
+++ b/arch/powerpc/kexec/elf_64.c
@@ -52,9 +52,13 @@ static void *elf64_load(struct kimage *image, char *kernel_buf,
 	if (IS_ENABLED(CONFIG_CRASH_DUMP) && image->type == KEXEC_TYPE_CRASH) {
 		/* min & max buffer values for kdump case */
 		kbuf.buf_min = pbuf.buf_min = crashk_res.start;
-		kbuf.buf_max = pbuf.buf_max =
-				((crashk_res.end < ppc64_rma_size) ?
-				 crashk_res.end : (ppc64_rma_size - 1));
+
+		if (crashk_low_res.end)
+			kbuf.buf_max = pbuf.buf_max = crashk_res.end;
+		else
+			kbuf.buf_max = pbuf.buf_max =
+					((crashk_res.end < ppc64_rma_size) ?
+					crashk_res.end : (ppc64_rma_size - 1));
 	}
 
 	ret = kexec_elf_load(image, &ehdr, &elf_info, &kbuf, &kernel_load_addr);
diff --git a/arch/powerpc/kexec/file_load_64.c b/arch/powerpc/kexec/file_load_64.c
index bd80c5fb1b1f..4ccec2960fdf 100644
--- a/arch/powerpc/kexec/file_load_64.c
+++ b/arch/powerpc/kexec/file_load_64.c
@@ -727,6 +727,7 @@ int setup_new_fdt_ppc64(const struct kimage *image, void *fdt, struct crash_mem
 	int i, nr_ranges, ret;
 
 #ifdef CONFIG_CRASH_DUMP
+	uint64_t crashk_start;
 	/*
 	 * Restrict memory usage for kdump kernel by setting up
 	 * usable memory ranges and memory reserve map.
@@ -746,8 +747,8 @@ int setup_new_fdt_ppc64(const struct kimage *image, void *fdt, struct crash_mem
 		 * Ensure we don't touch crashed kernel's memory except the
 		 * first 64K of RAM, which will be backed up.
 		 */
-		ret = fdt_add_mem_rsv(fdt, BACKUP_SRC_END + 1,
-				      crashk_res.start - BACKUP_SRC_SIZE);
+		crashk_start = crashk_low_res.end ? crashk_low_res.start : crashk_res.start;
+		ret = fdt_add_mem_rsv(fdt, BACKUP_SRC_END + 1, crashk_start - BACKUP_SRC_SIZE);
 		if (ret) {
 			pr_err("Error reserving crash memory: %s\n",
 			       fdt_strerror(ret));
diff --git a/arch/powerpc/kexec/ranges.c b/arch/powerpc/kexec/ranges.c
index 539061d14a77..b01e314c19ee 100644
--- a/arch/powerpc/kexec/ranges.c
+++ b/arch/powerpc/kexec/ranges.c
@@ -517,14 +517,26 @@ int get_usable_memory_ranges(struct crash_mem **mem_ranges)
 
 	/*
 	 * Early boot failure observed on guests when low memory (first memory
-	 * block?) is not added to usable memory. So, add [0, crashk_res.end]
-	 * instead of [crashk_res.start, crashk_res.end] to workaround it.
+	 * block?) is not added to usable memory. So, add [0, crashk_low_res.end]
+	 * if a low crash kernel region is reserved, followed by
+	 * [crashk_res.start, crashk_res.end]. Otherwise, add [0, crashk_res.end].
 	 * Also, crashed kernel's memory must be added to reserve map to
 	 * avoid kdump kernel from using it.
 	 */
-	ret = add_mem_range(mem_ranges, 0, crashk_res.end + 1);
-	if (ret)
-		goto out;
+	if (crashk_low_res.end) {
+		ret = add_mem_range(mem_ranges, 0, crashk_low_res.end + 1);
+		if (ret)
+			goto out;
+
+		ret = add_mem_range(mem_ranges, crashk_res.start,
+				    crashk_res.end - crashk_res.start + 1);
+		if (ret)
+			goto out;
+	} else {
+		ret = add_mem_range(mem_ranges, 0, crashk_res.end + 1);
+		if (ret)
+			goto out;
+	}
 
 	for (i = 0; i < crashk_cma_cnt; i++) {
 		ret = add_mem_range(mem_ranges, crashk_cma_ranges[i].start,
-- 
2.56.1


