Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98551606A684
	for <kexec@archiver.kernel.org>; Wed, 30 Dec 2026 10:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PyEHxfz7;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V6bH6XjG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jr6O4jlsFjabArvuv8rZEaCOhFoxpMPFEBSeKHLnYbg=; b=PyEHxfz7yyO67W
	0bNbY4BAfsHnNL3NPN9xg19DiYhPON6iJsXoirNKRvvWIVCcCSR8e1a8DK1ImQ4WxjIGocekrqfDH
	hyMw5JSLZ31sTDasCv0EGt20Mc/5b99oRFSrTrHPzsmxbG8eS1WqWnsN/q/aFqKopW0CB4OJQKWWv
	DrkWVgkIT0lRui8dX9tzKnR9uDxPpNgoYW3Eq91Um1u8HQswLD/2U7v94lelK4/LRbk9ZFW37mHeW
	mTHbyQNYZPI3IkqSdgm4+UFHvP3Eq4cOPWKl622cW90qn+G1/uM001edJXchQQjVCF0EF0XcDL0X9
	mqGmyGKn360a0a/xi6Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirFq-00000005U0Z-1KoV;
	Wed, 30 Dec 2026 10:50:02 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirFo-00000005TzI-0wWZ
	for kexec@lists.infradead.org;
	Wed, 30 Dec 2026 10:50:01 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUA0Rax2147495;
	Wed, 30 Dec 2026 10:49:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Jr6O4jlsFjabArvuv
	8rZEaCOhFoxpMPFEBSeKHLnYbg=; b=V6bH6XjG7ITKVZAad+kYQdOePeZ+dF0OG
	3021+hvzrlziM/JMdjHnquExIlwP7I2kcMhekW2rw6JoiWFqriIl4e3X2QuWN1Eq
	xyVZ4qUfIZ1sA1TUZj4CGxMbCO5zSWD0iZDahrWGPYw9pWODfM5gqoXITKSz0UeZ
	z+qyEHUYr06iSPOdqx4GyXY3nvUKUY7HfHME388HeL5Jm14iXwYZuvVQ5U5KeVxe
	2IZ8NPPpEMqrdJAQoYaLPUl9btgsSoGIe4aM5vnH5xCzg8hnfDx+fKDcLLs+9KSH
	uyruWyHnpC8OzMsDf6mey5YXncvEgtOo5VW+D834T855jvUur9fgA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hwmw8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 10:49:51 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU9nKnD059493;
	Wed, 30 Dec 2026 10:49:50 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvh0hth98-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 10:49:50 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BUAnnjn29491746
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 10:49:49 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9749458057;
	Wed, 30 Dec 2026 10:49:49 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D3E6158058;
	Wed, 30 Dec 2026 10:49:43 +0000 (GMT)
Received: from li-4f5ba44c-27d4-11b2-a85c-a08f5b49eada.ibm.com.domain.name (unknown [9.43.51.179])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 10:49:43 +0000 (GMT)
From: Sourabh Jain <sourabhjain@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        ritesh.list@gmail.com, sshegde@linux.ibm.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
        hbathini@linux.ibm.com, adityag@linux.ibm.com, venkat88@linux.ibm.com,
        stable@vger.kernel.org, tasmiya@linux.ibm.com,
        kexec@lists.infradead.org, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH 1/1] powerpc: Fix usable-memory parsing for skipped LMBs
Date: Wed, 30 Dec 2026 16:19:22 +0530
Message-ID: <20261230104923.929019-2-sourabhjain@linux.ibm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230104923.929019-1-sourabhjain@linux.ibm.com>
References: <20261230104923.929019-1-sourabhjain@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzOSBTYWx0ZWRfX8TSeUv8zWhk8
 SmOW9Ct67u9DpQjW/WQx96my4pdIlKpy1LSNclYJs00r8gEHX/AW/z4CpsbYLvnVhB0AQbePI0a
 lHZ1Ak103m9K40eleRRalGV5fwbb0as=
X-Proofpoint-GUID: -P9SaVb6778_xlRYyIMXVRl0VTE5oXcC
X-Proofpoint-ORIG-GUID: 0sBHabIBB0ckyYCKlJlYicTeUFOfz1ke
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzOSBTYWx0ZWRfX4J5dAl9u759L
 rT9uKhreq+kgFGehbXFgANNFnlZVuOVfZmYGiwxKvErlkfDOv8is/HhpL7W9BNBgRA6A3XWwK1A
 4/zd5M1kzlR0CwVk4nTPbQm32HQNT2UGiSsfiqWy/EkK8tVI81N/KS/UOVnS9Pbi3HPYhe+QfzL
 edhJkLDi++tYV7s0tC3lTuFVvKy94KNCdHcpdwfPb//OWJO++cA5C1OVLaasFqsG0N/ywOVlic0
 +4O29VS7mb8fFp0TbHR0kLIGVSs8W2p+gAXZs+swYf+Wk+PSZju8xsTFpw9ucNzCSWEDmtKej0R
 9nI2Tnyq9N64SMLiRDbBpAG4OIdfa8fcICQNs3spjr5sqp2vGWSIJ9SiaQqUwTCBZjgfCzUniC4
 wRrNtmnund0BktyFsPcubBtBre5IzthVX8f0vcgKsoXWfFNXd7qSYjq5eMv2DBZlbnvUv3pWCjV
 I/I1MFCafIGdJmBXQ2w==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b34e1cf cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=7H5KSwL4fNBDYHEcjjsA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_025000_391715_3FDEF46B 
X-CRM114-Status: GOOD (  27.76  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In a kexec/kdump kernel, linux,drconf-usable-memory holds one entry
for each LMB in ibm,dynamic-memory (or ibm,dynamic-memory-v2): a
counter 'p' followed by 'p' (base, size) pairs. The entries are
parsed sequentially through the 'usm' cursor, so each LMB must
consume its own entry.

early_init_drmem_lmb() returns early for reserved or unassigned LMBs
without advancing 'usm'. Later LMBs then parse entries belonging to
earlier ones. Here, the last two LMBs (a hotplugged 512M DIMM) read
the entries of the first two, and apply their own hotplug flag to
those ranges.

This was seen on a KVM pseries guest with crashkernel=512M and the
following QEMU memory configuration:

  -m 10G,maxmem=12G,slots=8
  -object memory-backend-ram,id=dimm1,size=512M
  -device pc-dimm,id=dimm1,memdev=dimm1

First kernel, where the last region is correctly marked hotplug
(flags: 0x1):

MEMBLOCK configuration:
 memory size = 0x00000002a0000000 reserved size = 0x0000000026c80000
 memory.cnt  = 0x2
 memory[0x0]     [0x0000000000000000-0x000000027fffffff], 0x0000000280000000 bytes flags: 0x0
 memory[0x1]     [0x0000000280000000-0x000000029fffffff], 0x0000000020000000 bytes flags: 0x1

kdump kernel, where the first region is wrongly marked hotplug:

MEMBLOCK configuration:
 memory size = 0x0000000040000000 reserved size = 0x000000002591a67a
 memory.cnt  = 0x2
 memory[0x0] [0x0000000000000000-0x000000001fffffff], 0x0000000020000000 bytes flags: 0x1
 memory[0x1] [0x0000000020000000-0x000000003fffffff], 0x0000000020000000 bytes flags: 0x0

The wrong hotplug flag is what breaks the kdump boot. memblock merges
adjacent regions only if their flags match. If the first region were
not wrongly marked hotplug, the kdump kernel would see a single region,
0x0-0x3fffffff. Instead, it is split in two:

 0x00000000-0x1fffffff  first kernel's memory, reserved so that it
                        can be captured in the vmcore
 0x20000000-0x3fffffff  memory available to the kdump kernel

radix_init_pgtable() creates the linear mapping one memblock region
at a time, and allocates the page tables for a region from within
that same region. It starts with 0x0-0x1fffffff, which has no free
memory because it is reserved. The free memory in the second region
cannot be used for this, so the allocation fails and the kdump kernel
panics:

vpanic()
panic()
early_alloc_pgtable()
early_map_kernel_page()
__map_kernel_page()
create_physical_mapping()
radix_init_pgtable()
radix__early_init_mmu()
early_setup()
start_here_multiplatform()

numa_setup_drmem_lmb() has the same bug: skipping reserved or
unassigned LMBs without advancing 'usm' causes subsequent LMBs to
read earlier entries and assign those ranges to the wrong NUMA node
via memblock_set_node().

Read the counter before checking the LMB flags in both functions, and
advance 'usm' past the pairs of any skipped LMB.

Reported-by: Tasmiya Nalatwad <tasmiya@linux.ibm.com>
Fixes: cf00085d8045 ("powerpc: Add support for dynamic reconfiguration memory in kexec/kdump kernels")
Signed-off-by: Sourabh Jain <sourabhjain@linux.ibm.com>
---
 arch/powerpc/kernel/prom.c | 32 +++++++++++++++++---------------
 arch/powerpc/mm/numa.c     | 33 +++++++++++++++++++++------------
 2 files changed, 38 insertions(+), 27 deletions(-)

diff --git a/arch/powerpc/kernel/prom.c b/arch/powerpc/kernel/prom.c
index d218c8cc1f73..8d190fb60583 100644
--- a/arch/powerpc/kernel/prom.c
+++ b/arch/powerpc/kernel/prom.c
@@ -536,30 +536,32 @@ static int  __init early_init_drmem_lmb(struct drmem_lmb *lmb,
 	size = drmem_lmb_size();
 	rngs = 1;
 
-	/*
-	 * Skip this block if the reserved bit is set in flags
-	 * or if the block is not assigned to this partition.
-	 */
-	if ((lmb->flags & DRCONF_MEM_RESERVED) ||
-	    !(lmb->flags & DRCONF_MEM_ASSIGNED))
-		return 0;
-
-	if (*usm)
+	if (*usm) {
 		is_kexec_kdump = 1;
 
-	if (is_kexec_kdump) {
 		/*
-		 * For each memblock in ibm,dynamic-memory, a
-		 * corresponding entry in linux,drconf-usable-memory
-		 * property contains a counter 'p' followed by 'p'
-		 * (base, size) duple. Now read the counter from
-		 * linux,drconf-usable-memory property
+		 * For each LMB in ibm,dynamic-memory (or ibm,dynamic-memory-v2),
+		 * a corresponding entry in linux,drconf-usable-memory property
+		 * contains a counter 'p' followed by 'p' (base, size) duple.
+		 * Read the counter before any check that can skip this LMB.
 		 */
 		rngs = dt_mem_next_cell(dt_root_size_cells, usm);
 		if (!rngs) /* there are no (base, size) duple */
 			return 0;
 	}
 
+	/*
+	 * Skip this block if the reserved bit is set in flags
+	 * or if the block is not assigned to this partition.
+	 */
+	if ((lmb->flags & DRCONF_MEM_RESERVED) || !(lmb->flags & DRCONF_MEM_ASSIGNED)) {
+		/* Skip the ranges associated with this LMB. */
+		if (is_kexec_kdump)
+			*usm += rngs * (dt_root_addr_cells + dt_root_size_cells);
+
+		return 0;
+	}
+
 	do {
 		if (is_kexec_kdump) {
 			base = dt_mem_next_cell(dt_root_addr_cells, usm);
diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index 489f9cbc0b76..aa96826f11b1 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -866,27 +866,36 @@ static int __init numa_setup_drmem_lmb(struct drmem_lmb *lmb,
 	unsigned long base, size, sz;
 	int nid;
 
-	/*
-	 * Skip this block if the reserved bit is set in flags (0x80)
-	 * or if the block is not assigned to this partition (0x8)
-	 */
-	if ((lmb->flags & DRCONF_MEM_RESERVED)
-	    || !(lmb->flags & DRCONF_MEM_ASSIGNED))
-		return 0;
-
-	if (*usm)
-		is_kexec_kdump = 1;
-
 	base = lmb->base_addr;
 	size = drmem_lmb_size();
 	ranges = 1;
 
-	if (is_kexec_kdump) {
+	if (*usm) {
+		is_kexec_kdump = 1;
+
+		/*
+		 * For each LMB in ibm,dynamic-memory (or ibm,dynamic-memory-v2),
+		 * a corresponding entry in linux,drconf-usable-memory property
+		 * contains a counter 'p' followed by 'p' (base, size) duple.
+		 * Read the counter before any check that can skip this LMB.
+		 */
 		ranges = read_usm_ranges(usm);
 		if (!ranges) /* there are no (base, size) duple */
 			return 0;
 	}
 
+	/*
+	 * Skip this block if the reserved bit is set in flags (0x80)
+	 * or if the block is not assigned to this partition (0x8)
+	 */
+	if ((lmb->flags & DRCONF_MEM_RESERVED) || !(lmb->flags & DRCONF_MEM_ASSIGNED)) {
+		/* Skip the ranges associated with this LMB. */
+		if (is_kexec_kdump)
+			*usm += ranges * (n_mem_addr_cells + n_mem_size_cells);
+
+		return 0;
+	}
+
 	do {
 		if (is_kexec_kdump) {
 			base = read_n_cells(n_mem_addr_cells, usm);
-- 
2.98.0


