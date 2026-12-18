Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135FA606A338
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 04:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LDxA0Ou6;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QPzH0wH1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fPwSNjQVshAS+dEBl6TCP8YkcYkjNIWJ2sebHHj/5eI=; b=LDxA0Ou6sDFHdW
	RErvQmsIFS6usNdOAWW2X/F0zQXTj/lp1mKsiwTVFkmS5cNrEdgl2q25fmQHBgQJYVFr1P8E/Fpze
	a4HMvjqVT7IoBawERF8srIG1UVJU/APTs7WFVZ+awYsfaT5W45BpGJcCVOOqmA+/x1Z43SOxEu2Ds
	Jj6FgRmEV9XFELn69LvSAWN1PvKJb/dn4kwtRWAhIFJngEsee0lIGyfkZiXXD3Jf8GweREe4ERqqY
	6OiWlOmF5qHCAuiNnLf+28KvYUz146QQYYxEn2IDmtz5mfc0GAl8JDCVEPljzvw4u2myAHjKAeG0A
	vGxfsQe0zaWxl8/fOLNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePqQ-00000001BiX-3M8j;
	Fri, 18 Dec 2026 04:45:26 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePqO-00000001Bh6-1V2L
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 04:45:25 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40UFG3179019;
	Fri, 18 Dec 2026 04:45:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=fPwSNjQVshAS+dEBl
	6TCP8YkcYkjNIWJ2sebHHj/5eI=; b=QPzH0wH1ui3NHApF+82dl5bAH0dQFgCPf
	3xmHGk8PPxp29yHIILbGjrtb+T9oKnaBfonVtJDxiOEW7H0S9OU9g0WVgDPAvIDq
	mrltG1jQBxFJtKk3Xgliqi0PpDJK6B2JJw0dLC/JVmuOsMVBaCyaCAHUDOjimyXS
	zcIHDxWgQ+HyNje2KtZvFsUvNnIO9HixEpS1QfnSFhMlgXzpafXkSvPLNoxMBOuA
	zu54bJ0LSTsHNfmMCe3pLrcc/7cCuR0+7IyPxljVNVYFgTFCAq2a0mVjz+0WEW+g
	FBo7SWkXu1X7xPK3B9wFCy+xFVw/XtMuzjE39zeFp1U+x6oNHYkgw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg5hqa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:45:05 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3ntfN1753455;
	Fri, 18 Dec 2026 04:45:05 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvfgqqj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:45:05 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI4j42x1966798
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 04:45:04 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3025858063;
	Fri, 18 Dec 2026 04:45:04 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2CA2258059;
	Fri, 18 Dec 2026 04:44:58 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.0.180])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 04:44:57 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Hari Bathini <hbathini@linux.ibm.com>
Cc: Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Dave Young <ruirui.yang@linux.dev>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v4 5/5] powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()
Date: Fri, 18 Dec 2026 10:12:07 +0530
Message-ID: <20261218044203.685330-12-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218044203.685330-7-srikar@linux.ibm.com>
References: <20261218044203.685330-7-srikar@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: g4ydtVMlgywFyqqXz3mTpcMgFP5_fgQw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX1ggAFB2/Sy+O
 Wvv9QQUfuwf7AqiKnC2ssy+dWx1bcMPPL95lqUaF7F5oqsjsSvVa2jXUlyI2sSyGNA+nXQiRcSD
 d/0d3KQea1LeOM+ixpoiqjJFl4aQfuA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfXyLHe80KF+m65
 Noo7OVk1N//9JBM53b3/ihpTlzVCt6wCspM9q0bDRZqShIFI+ogAejW3TLBgy5tHnv/DShAKNdX
 UbtL7293bJ72T3rE7Z6F4iV8rUJQW67BJJs4+dMX0k8fwLBLcfFf01EiZsFLeEOeYjJq8by7gZW
 DT96o2UIaHd4uDywIt/IOheTL/7LDnT5bdILUfp/kuRFa149/PXQybS3pgjRpzMreMLVZucpVRd
 vBCl8Nb2hldT0BiFvQNoKSNL05AFmvH+JmY/hqheA7k7ebSdRLC/sqG+dphRpMo+hZQJTGDcBhZ
 WN6K3jgvfbCUdW1QZcaw0x8ZIDOVJ9GscX+vP+QsVqSF2dIjeb/QwokcxiROoZMAXvaszrwBXEE
 yx7ptqSl6vs0SrkN4jNgQGSnMvHU1YSpCJ4kppTEDG0mAbw/iudAdEIRbshWrodzQQc1IO4tsnH
 MRuA6NzmVpnQ1xr/ghQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b24ba52 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=Yc4H-riGG7dm2d1iAFYA:9
X-Proofpoint-GUID: eEJ-RMk9TWCJK6et9ep3ZuADZU7GdkEH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_204524_518905_2D5BA5BE 
X-CRM114-Status: GOOD (  28.89  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During kexec_file_load (kexec -s) on 64-bit PowerPC platforms (both
pseries and PowerNV), update_cpus_node() deletes all CPU subnodes under
/cpus in the FDT and re-adds them sequentially from the live device
tree. Because fdt_add_subnode() inserts each new subnode at the head of
the parent's child list, rebuilding /cpus this way reverses the order of
all CPU nodes in the FDT. Additionally, prior DLPAR CPU add/remove
operations prepend newly attached CPU nodes to the head of the live
device tree's /cpus child list, altering their relative order.

On both PowerVM (pseries) and OPAL (PowerNV), firmware populates /cpus
subnodes in ascending hardware CPU ID order at boot, and
smp_setup_cpu_maps() assigns logical CPU numbers by walking /cpus in
device-tree order. When the kexec/kdump kernel subsequently boots with
a reversed or reordered FDT, logical CPU numbering and NUMA node
assignments end up inverted or shifted. For example, on a 12-core
(96-CPU) system across 3 NUMA nodes:

At initial boot (and with this fix):
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       0-55
  NUMA node2 CPU(s):                       56-63
  NUMA node3 CPU(s):                       64-95

With kexec -s before this fix:
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       40-95
  NUMA node2 CPU(s):                       32-39
  NUMA node3 CPU(s):                       0-31

Move add_cpu_node_fdt() out of CONFIG_CRASH_HOTPLUG and reuse it in
update_cpus_node() so subnodes are consistently named using
kbasename(dn->full_name) and duplicate entries are skipped if already
present. Collect the live /cpus CPU device nodes in update_cpus_node()
retrying the count and collection walks if concurrent DLPAR operations
add CPU nodes in between. Sort the collected nodes in descending order
of their base hardware CPU ID ("ibm,ppc-interrupt-server#s" or "reg",
falling back to U32_MAX if neither property is present, with the node
name as a deterministic tie-breaker) and insert them into the FDT via
add_cpu_node_fdt() so that fdt_add_subnode() places them in ascending
order matching initial boot.

Fixes: 40c753993e3a ("powerpc/kexec_file: Use current CPU info while setting up FDT")
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/kexec/core_64.c | 224 ++++++++++++++++++++++-------------
 1 file changed, 140 insertions(+), 84 deletions(-)

diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index 41468145d390..3b62c88dbb18 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -18,6 +18,7 @@
 #include <linux/hardirq.h>
 #include <linux/of.h>
 #include <linux/libfdt.h>
+#include <linux/sort.h>
 
 #include <asm/page.h>
 #include <asm/current.h>
@@ -477,92 +478,8 @@ static int add_node_props(void *fdt, int node_offset, const struct device_node *
 	}
 	return ret;
 }
-#endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_HOTPLUG */
 
-#ifdef CONFIG_KEXEC_FILE
-/**
- * update_cpus_node - Update cpus node of flattened device tree using of_root
- *                    device node.
- * @fdt:              Flattened device tree of the kernel.
- *
- * Returns 0 on success, negative errno on error.
- *
- * Note: expecting no subnodes under /cpus/<node> with device_type == "cpu".
- * If this changes, update this function to include them.
- */
-int update_cpus_node(void *fdt)
-{
-	int prev_node_offset;
-	const char *device_type;
-	const struct fdt_property *prop;
-	struct device_node *cpus_node, *dn;
-	int cpus_offset, cpus_subnode_offset, ret = 0;
 
-	cpus_offset = fdt_path_offset(fdt, "/cpus");
-	if (cpus_offset < 0 && cpus_offset != -FDT_ERR_NOTFOUND) {
-		pr_err("Malformed device tree: error reading /cpus node: %s\n",
-		       fdt_strerror(cpus_offset));
-		return cpus_offset;
-	}
-
-	prev_node_offset = cpus_offset;
-	/* Delete sub-nodes of /cpus node with device_type == "cpu" */
-	for (cpus_subnode_offset = fdt_first_subnode(fdt, cpus_offset); cpus_subnode_offset >= 0;) {
-		/* Ignore nodes that do not have a device_type property or device_type != "cpu" */
-		prop = fdt_get_property(fdt, cpus_subnode_offset, "device_type", NULL);
-		if (!prop || strcmp(prop->data, "cpu")) {
-			prev_node_offset = cpus_subnode_offset;
-			goto next_node;
-		}
-
-		ret = fdt_del_node(fdt, cpus_subnode_offset);
-		if (ret < 0) {
-			pr_err("Failed to delete a cpus sub-node: %s\n", fdt_strerror(ret));
-			return ret;
-		}
-next_node:
-		if (prev_node_offset == cpus_offset)
-			cpus_subnode_offset = fdt_first_subnode(fdt, cpus_offset);
-		else
-			cpus_subnode_offset = fdt_next_subnode(fdt, prev_node_offset);
-	}
-
-	cpus_node = of_find_node_by_path("/cpus");
-	/* Fail here to avoid kexec/kdump kernel boot hung */
-	if (!cpus_node) {
-		pr_err("No /cpus node found\n");
-		return -EINVAL;
-	}
-
-	/* Add all /cpus sub-nodes of device_type == "cpu" to FDT */
-	for_each_child_of_node(cpus_node, dn) {
-		/* Ignore device nodes that do not have a device_type property
-		 * or device_type != "cpu".
-		 */
-		device_type = of_get_property(dn, "device_type", NULL);
-		if (!device_type || strcmp(device_type, "cpu"))
-			continue;
-
-		cpus_subnode_offset = fdt_add_subnode(fdt, cpus_offset, dn->full_name);
-		if (cpus_subnode_offset < 0) {
-			pr_err("Unable to add %s subnode: %s\n", dn->full_name,
-			       fdt_strerror(cpus_subnode_offset));
-			ret = cpus_subnode_offset;
-			goto out;
-		}
-
-		ret = add_node_props(fdt, cpus_subnode_offset, dn);
-		if (ret < 0)
-			goto out;
-	}
-out:
-	of_node_put(cpus_node);
-	of_node_put(dn);
-	return ret;
-}
-#endif /* CONFIG_KEXEC_FILE */
-
-#ifdef CONFIG_CRASH_HOTPLUG
 /**
  * add_cpu_node_fdt - Add the node of a CPU to the /cpus node of the FDT.
  * @dn:		      Device node associated with the CPU core.
@@ -608,7 +525,146 @@ static int add_cpu_node_fdt(struct device_node *dn, void *fdt)
 
 	return ret;
 }
+#endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_HOTPLUG */
 
+#ifdef CONFIG_KEXEC_FILE
+static u32 cpu_node_id(const struct device_node *dn)
+{
+	u32 id;
+
+	/*
+	 * Each /cpus subnode represents a core whose interrupt servers
+	 * (or reg) start at the core's base hardware thread ID.
+	 */
+	if (!of_property_read_u32(dn, "ibm,ppc-interrupt-server#s", &id))
+		return id;
+
+	if (!of_property_read_u32(dn, "reg", &id))
+		return id;
+
+	return U32_MAX;
+}
+
+static int cpu_node_cmp(const void *a, const void *b)
+{
+	const struct device_node *dna = *(const struct device_node * const *)a;
+	const struct device_node *dnb = *(const struct device_node * const *)b;
+	u32 ida = cpu_node_id(dna);
+	u32 idb = cpu_node_id(dnb);
+
+	/* Sort descending so fdt_add_subnode() produces ascending FDT order */
+	if (ida < idb)
+		return 1;
+	if (ida > idb)
+		return -1;
+
+	return strcmp(kbasename(dnb->full_name), kbasename(dna->full_name));
+}
+
+/**
+ * update_cpus_node - Update cpus node of flattened device tree using of_root
+ *                    device node.
+ * @fdt:              Flattened device tree of the kernel.
+ *
+ * Returns 0 on success, negative errno on error.
+ *
+ * Note: expecting no subnodes under /cpus/<node> with device_type == "cpu".
+ * If this changes, update this function to include them.
+ */
+int update_cpus_node(void *fdt)
+{
+	int prev_node_offset;
+	const struct fdt_property *prop;
+	struct device_node *cpus_node, *dn, **cpu_nodes;
+	int cpus_offset, cpus_subnode_offset, nr_cpus, i, ret = 0;
+
+	cpus_offset = fdt_path_offset(fdt, "/cpus");
+	if (cpus_offset < 0 && cpus_offset != -FDT_ERR_NOTFOUND) {
+		pr_err("Malformed device tree: error reading /cpus node: %s\n",
+		       fdt_strerror(cpus_offset));
+		return cpus_offset;
+	}
+
+	prev_node_offset = cpus_offset;
+	/* Delete sub-nodes of /cpus node with device_type == "cpu" */
+	for (cpus_subnode_offset = fdt_first_subnode(fdt, cpus_offset); cpus_subnode_offset >= 0;) {
+		/* Ignore nodes that do not have a device_type property or device_type != "cpu" */
+		prop = fdt_get_property(fdt, cpus_subnode_offset, "device_type", NULL);
+		if (!prop || strcmp(prop->data, "cpu")) {
+			prev_node_offset = cpus_subnode_offset;
+			goto next_node;
+		}
+
+		ret = fdt_del_node(fdt, cpus_subnode_offset);
+		if (ret < 0) {
+			pr_err("Failed to delete a cpus sub-node: %s\n", fdt_strerror(ret));
+			return ret;
+		}
+next_node:
+		if (prev_node_offset == cpus_offset)
+			cpus_subnode_offset = fdt_first_subnode(fdt, cpus_offset);
+		else
+			cpus_subnode_offset = fdt_next_subnode(fdt, prev_node_offset);
+	}
+
+	cpus_node = of_find_node_by_path("/cpus");
+	/* Fail here to avoid kexec/kdump kernel boot hung */
+	if (!cpus_node) {
+		pr_err("No /cpus node found\n");
+		return -EINVAL;
+	}
+
+retry:
+	nr_cpus = 0;
+	for_each_child_of_node(cpus_node, dn) {
+		if (of_node_is_type(dn, "cpu"))
+			nr_cpus++;
+	}
+
+	cpu_nodes = kcalloc(nr_cpus, sizeof(*cpu_nodes), GFP_KERNEL);
+	if (!cpu_nodes) {
+		of_node_put(cpus_node);
+		return -ENOMEM;
+	}
+
+	i = 0;
+	for_each_child_of_node(cpus_node, dn) {
+		if (!of_node_is_type(dn, "cpu"))
+			continue;
+
+		if (i >= nr_cpus) {
+			of_node_put(dn);
+			while (i > 0)
+				of_node_put(cpu_nodes[--i]);
+			kfree(cpu_nodes);
+			goto retry;
+		}
+		cpu_nodes[i++] = of_node_get(dn);
+	}
+	/* Update nr_cpus in case nodes were detached between the two walks */
+	nr_cpus = i;
+
+	/*
+	 * Sort in descending hardware CPU ID order so fdt_add_subnode()
+	 * inserts them into the FDT in ascending order, even after DLPAR
+	 * add/remove operations have reordered of_root's child list.
+	 */
+	sort(cpu_nodes, nr_cpus, sizeof(*cpu_nodes), cpu_node_cmp, NULL);
+	for (i = 0; i < nr_cpus; i++) {
+		ret = add_cpu_node_fdt(cpu_nodes[i], fdt);
+		if (ret < 0)
+			break;
+	}
+
+	for (i = 0; i < nr_cpus; i++)
+		of_node_put(cpu_nodes[i]);
+	kfree(cpu_nodes);
+	of_node_put(cpus_node);
+	return ret;
+}
+#endif /* CONFIG_KEXEC_FILE */
+
+#ifdef CONFIG_CRASH_HOTPLUG
 /**
  * remove_cpu_node_fdt - Remove node of a CPU from the /cpus node of the FDT.
  * @dn:			 Device node associated with the CPU core.
-- 
2.52.0


