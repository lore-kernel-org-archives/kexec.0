Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53180606A321
	for <kexec@archiver.kernel.org>; Sat, 26 Dec 2026 01:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I8iFBE5d;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gUKwfJZ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C+RS/0khWa/CItfPEo1smzUjesJq2qTph0ocIIoOf9w=; b=I8iFBE5dhEBKKO
	3Bq7Z2KJrZyGvG7jrMLU08FLbciie7GudyyxAHcKbE6iLyY2MAjcjoh75YH3KqqQO5f6CzZnBI02C
	9e+6vSJs7FhhC0zTvdyX2r+4tvZGEfroDGJtMyquUQdnIeNAr3wsO54V+kyFAYN+jMt8leiVRZCqj
	EyXQJBmUc5cvBFeq7nB9A2UqPJzjQBswveg0haLZ17+FBzEFrVfPUN0wGOdukXPHGVY8/cn44Iq81
	JptTkR4U2aAs3Brh/BgK/8VyHJkw0vjPywDMAkalYZb6Y8Ca+ZkVaDT1EplNkXJ9Bb+VolWEU5eYV
	Brxc0eSbTlEkzy2+Kzyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGo4-0000000Gtph-0Lvn;
	Sat, 26 Dec 2026 01:42:48 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGnx-0000000Gtp3-3MmD
	for kexec@lists.infradead.org;
	Sat, 26 Dec 2026 01:42:43 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ0Njpx2424168;
	Sat, 26 Dec 2026 01:42:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=C+RS/0khWa/CItfPE
	o1smzUjesJq2qTph0ocIIoOf9w=; b=gUKwfJZ81EzUttR2pgPP7MPde5g8vgnqR
	0yATHENoiZJobVFC51kCHfA/IDYcaqYECZa6r+48xksKUtJSbEQDaurIj2oUcqYd
	IxbkTy3odzJGpLqpfcoPIwT+/5nmMhXVOnhOUlg+yLJTUUa8ullAXHv5HlxRJ7Lj
	PrUT2CVa7MIWrtblcjHpm70of6aLY3mSWWhmlk+pJcdp7LUclJgxqCFWZwVb2YPg
	2sroKNdCHAn9mmb9pOVQwIEHrBK9tDs98E2KGaFslkddTEa3F7dNp6kpO4hTReGo
	RoBmsIxpvzNEG3fukeJOyKrnc2osxEnKH+7uxArU09mAMiYR/6Ltg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hg4ns-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:29 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnP2s734275;
	Sat, 26 Dec 2026 01:42:29 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jsy4v8qx3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:29 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ1gRhi26739386
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 01:42:27 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4C2355806A;
	Sat, 26 Dec 2026 01:42:27 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CE68F5806F;
	Sat, 26 Dec 2026 01:42:20 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 01:42:20 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Hari Bathini <hbathini@linux.ibm.com>, kexec@lists.infradead.org,
        Samir M <samir@linux.ibm.com>
Subject: [PATCH v5 2/5] powerpc/kexec: Implement ppc_crash_update_fdt() with per-CPU FDT helpers
Date: Sat, 26 Dec 2026 07:11:01 +0530
Message-ID: <20261226014100.240260-9-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226014100.240260-7-srikar@linux.ibm.com>
References: <20261226014100.240260-7-srikar@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfXxz0uGiOIxQ8T
 FG4cMAcSvwT3a5rHFyIoZxnL84YQyI7xDuGVSrc35UC6m31MkEOsBDMCJNwK4jAUPVKmpYe/u4r
 ceITstsyfWtunc/bXr8Db8QXUzbb3Tk=
X-Proofpoint-GUID: RbQbmE-h6LlH4dHX3Y3Mu2vNEmpqTaCT
X-Proofpoint-ORIG-GUID: NRPDqsdiAyeIpH70gOqlH1hoS2mqMPmW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfXz/slcwAQpxGW
 Z3YPrW0Os4m/ms4wfAYlBOYR4MapCZZwNCf/QO7Na/HR0mUIiTBPvR4nCUKN3HW1eOcmdiZtuVO
 4XDoHo0785iQKvxLWCKAgNFpnU2RvMEHePW5HdKLkjbiARRmxqQRdqnb/UG5EkprJb9guh2EKzO
 EgLUAMdzFK3fO2oSNYTzlYz3BwHtpWg4Njtl8my2JUXNa/OxBlwfspoIAatUZmELNy5wiVYwYOs
 xm3kxKUtCyq/Di3DR2xX+QEnj/KDH2rSFFOSpFNSEm8FE/nF3uuvPE1PBXufKosTvThBnTkvByw
 Lt7FhhVRmshyq0jPJFxK9cQcyLYT1NRID24WKb6BkYQ84RXqSnRvfdhF3DgVxrB9VdTtFd3cQAC
 HvZaLu3TKxdCLRbYUoAIwmIZxRezIRt9FnfzWny+wdphzHI8O+bVGYm7ijWAFqd52J31QTq2GTq
 PyOutcdxZTSjLAlK6qw==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b2f1b86 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=gov48X60ihak4Hp-WoEA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_174241_959323_47239700 
X-CRM114-Status: GOOD (  23.57  )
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement add_cpu_node_fdt(), remove_cpu_node_fdt(), and
ppc_crash_update_fdt() in arch/powerpc/kexec/core_64.c to update a
single CPU node in the crash kernel's FDT during DLPAR CPU add/remove
events without rebuilding or reversing the existing /cpus subtree.

Validate the FDT segment size against both struct fdt_header and
fdt_totalsize() before modifying the FDT in place, check specifically
for -FDT_ERR_NOTFOUND when probing existing subnodes, and temporarily
invalidate kexec_crash_image via xchg() around the update to protect
lockless panic-path readers.

Tested-by: Samir M <samir@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/include/asm/kexec.h |  13 +++
 arch/powerpc/kexec/core_64.c     | 150 +++++++++++++++++++++++++++++++
 2 files changed, 163 insertions(+)

diff --git a/arch/powerpc/include/asm/kexec.h b/arch/powerpc/include/asm/kexec.h
index e02710d6a2e1..afa3bd064ddf 100644
--- a/arch/powerpc/include/asm/kexec.h
+++ b/arch/powerpc/include/asm/kexec.h
@@ -50,6 +50,15 @@
 #define KEXEC_STATE_REAL_MODE 2
 
 #ifndef __ASSEMBLER__
+#include <linux/types.h>
+
+struct kimage;
+struct device_node;
+struct ppc_crash_fdt_arg {
+	struct device_node *dn;
+	bool add;
+};
+
 #include <asm/reg.h>
 
 typedef void (*crash_shutdown_t)(void);
@@ -151,6 +160,9 @@ unsigned int arch_crash_get_elfcorehdr_size(void);
 int machine_kexec_post_load(struct kimage *image);
 #define machine_kexec_post_load machine_kexec_post_load
 
+void ppc_crash_update_fdt(struct kimage *image, void *arg);
+#else /* CONFIG_CRASH_HOTPLUG */
+static inline void ppc_crash_update_fdt(struct kimage *image, void *arg) { }
 #endif /* CONFIG_CRASH_HOTPLUG */
 
 extern int crashing_cpu;
@@ -203,6 +215,7 @@ static inline void crash_send_ipi(void (*crash_ipi_callback)(struct pt_regs *))
 {
 }
 
+static inline void ppc_crash_update_fdt(struct kimage *image, void *arg) { }
 #endif /* CONFIG_CRASH_DUMP */
 
 #if defined(CONFIG_KEXEC_FILE) || defined(CONFIG_CRASH_DUMP)
diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index 58c13a59b93b..0a237e908003 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -559,3 +559,153 @@ int update_cpus_node(void *fdt)
 	return ret;
 }
 #endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP */
+
+#ifdef CONFIG_CRASH_HOTPLUG
+/**
+ * add_cpu_node_fdt - Add the node of a CPU to the /cpus node of the FDT.
+ * @dn:		      Device node associated with the CPU core.
+ * @fdt:	      Flattened device tree to update.
+ *
+ * Returns 0 on success (or if already present), negative FDT_ERR_* error
+ * code on error.
+ */
+static int add_cpu_node_fdt(struct device_node *dn, void *fdt)
+{
+	const char *name = kbasename(dn->full_name);
+	int cpus_offset, node_offset, ret;
+
+	cpus_offset = fdt_path_offset(fdt, "/cpus");
+	if (cpus_offset < 0) {
+		pr_err("Error reading /cpus node: %s\n", fdt_strerror(cpus_offset));
+		return cpus_offset;
+	}
+
+	/* Do nothing if node already exists in FDT */
+	node_offset = fdt_subnode_offset(fdt, cpus_offset, name);
+	if (node_offset >= 0)
+		return 0;
+
+	if (node_offset != -FDT_ERR_NOTFOUND) {
+		pr_err("Error finding %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
+
+	node_offset = fdt_add_subnode(fdt, cpus_offset, name);
+	if (node_offset < 0) {
+		pr_err("Unable to add %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
+
+	ret = add_node_props(fdt, node_offset, dn);
+	if (ret < 0) {
+		pr_err("Unable to add properties to %s: %s\n", name,
+		       fdt_strerror(ret));
+		fdt_del_node(fdt, node_offset);
+	}
+
+	return ret;
+}
+
+/**
+ * remove_cpu_node_fdt - Remove node of a CPU from the /cpus node of the FDT.
+ * @dn:			 Device node associated with the CPU core.
+ * @fdt:		 Flattened device tree to update.
+ *
+ * Returns 0 on success (or if already absent), negative FDT_ERR_* error
+ * code on error.
+ */
+static int remove_cpu_node_fdt(struct device_node *dn, void *fdt)
+{
+	const char *name = kbasename(dn->full_name);
+	int cpus_offset, node_offset, ret;
+
+	cpus_offset = fdt_path_offset(fdt, "/cpus");
+	if (cpus_offset < 0) {
+		pr_err("Error reading /cpus node: %s\n", fdt_strerror(cpus_offset));
+		return cpus_offset;
+	}
+
+	node_offset = fdt_subnode_offset(fdt, cpus_offset, name);
+	if (node_offset < 0) {
+		if (node_offset == -FDT_ERR_NOTFOUND)
+			return 0;
+
+		pr_err("Error finding %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
+
+	ret = fdt_del_node(fdt, node_offset);
+	if (ret < 0)
+		pr_err("Failed to delete %s subnode: %s\n", name,
+		       fdt_strerror(ret));
+
+	return ret;
+}
+
+/**
+ * get_fdt_index - Loop through the kexec segment array and find
+ *		   the index of the FDT segment.
+ * @image:	   kimage structure of the loaded crash kernel.
+ *
+ * Returns FDT segment index on success, -1 if not found.
+ */
+static int get_fdt_index(struct kimage *image)
+{
+	void *fdt;
+	int i;
+
+	for (i = 0; i < image->nr_segments; i++) {
+		if (image->segment[i].memsz < sizeof(struct fdt_header))
+			continue;
+
+		fdt = __va((void *)image->segment[i].mem);
+		if (fdt_check_header(fdt) == 0 &&
+		    fdt_totalsize(fdt) <= image->segment[i].memsz)
+			return i;
+	}
+
+	return -1;
+}
+
+/**
+ * ppc_crash_update_fdt - Update the FDT of the loaded crash kernel image on
+ *			   DLPAR CPU add or remove.
+ * @image:		   kimage structure of the loaded crash kernel.
+ * @arg:		   Pointer to struct ppc_crash_fdt_arg.
+ *
+ * Must be invoked as a callback via crash_update_hotplug(), which acquires
+ * crash_hotplug_lock() and kexec_trylock(), unprotects crashkernel memory,
+ * and verifies that @image matches kexec_crash_image with hotplug_support.
+ */
+void ppc_crash_update_fdt(struct kimage *image, void *arg)
+{
+	struct ppc_crash_fdt_arg *fdt_arg = arg;
+	int fdt_index;
+	void *fdt;
+
+	if (!fdt_arg || !fdt_arg->dn)
+		return;
+
+	fdt_index = get_fdt_index(image);
+	if (fdt_index < 0) {
+		pr_err("Unable to locate FDT segment in crash image\n");
+		return;
+	}
+
+	fdt = __va((void *)image->segment[fdt_index].mem);
+
+	/* Temporarily invalidate the crash image while FDT is updated */
+	xchg(&kexec_crash_image, NULL);
+
+	if (fdt_arg->add)
+		add_cpu_node_fdt(fdt_arg->dn, fdt);
+	else
+		remove_cpu_node_fdt(fdt_arg->dn, fdt);
+
+	/* The crash image is now valid once again */
+	xchg(&kexec_crash_image, image);
+}
+#endif /* CONFIG_CRASH_HOTPLUG */
-- 
2.52.0


