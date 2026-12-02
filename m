Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DEF606A31A
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4XAvJh0R;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h3f21eDH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2QKx4qxrU9yMcBPcsh/FMuZsgvFum41qsAx/MDe4nd8=; b=4XAvJh0RXO1+tUgi0wbkzwTEfR
	iPcmCa+2fP42SjxNqR0dLJOamIQA34mYoJbRVx0vfmrN37r1GyCDr2Q/0ECEETWvsQ/jN9FIY5My3
	c7kwJZQrXx2WbiEOmGRfJ0b0kCmX5fFnBsKtX9eDf8qHm65juRBrcVmaG6mW1T1B3RdNlUWWgu/8+
	o/jiQSnQ38WGxRvwtn84zL6RtYUdvlZVtF7P3aCW+t+ywPdMI6uH04gDxjUubFfeyraLV9b6AL8nY
	DU7BSXn0KSIgYWf/GrySEgTiUUZ/V/NQdxYG8MOoB79b/KTfLWg271XPzY++O1HGHnCYR+WuO0dhq
	8faIMXOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYWE-00000009pLp-28sM;
	Wed, 02 Dec 2026 00:48:22 +0000
Received: from mail-qk1-x745.google.com ([2607:f8b0:4864:20::745])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYWC-00000009pLS-3feF
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:48:22 +0000
Received: by mail-qk1-x745.google.com with SMTP id af79cd13be357-93f20addba1so1866909685a.1
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172499; x=1796777299; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2QKx4qxrU9yMcBPcsh/FMuZsgvFum41qsAx/MDe4nd8=;
        b=h3f21eDHQHPjEg/dBVtnbeg51sf4yB2rAriirI0R6NTEGm0bFN/HRYgmAJ8mVt972q
         k1846bbajIf4tET35TKEsnJ6cxGuHjxcBJ73IQUfZxayqfd73xavQtTwVBKKVAzMlHBr
         pw92xiaQbpKhvwvmfkC7VByEvMneLpIYno8S89izOm2j0MZpYfYpQP30r9d+uKwLn6R8
         eeH2+ynaHbcaVG9JH29EgRRy5ELqjJt8mfA49bb3f1BeMYW9oPfwsuYmWJ/HncAq1s27
         gN+zpfUztwXW5XoPTi0rs7jlYlzTC4umsn0ocO2UY1tlh76MUTwh44bMp4rwVgI55Xbf
         sNsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172499; x=1796777299;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2QKx4qxrU9yMcBPcsh/FMuZsgvFum41qsAx/MDe4nd8=;
        b=Rd0NTlkCIWDS4EWJPz9ustt/8WOuzXvqr9ECPi7pB/hUJHmE8d5n5peY/+EwpG4tcs
         etVoajrqEQacHt7xsIIhHg5R65AZdWXcBXxzY8YF4IIdq078y/V7fvW4EfuSdvpBbRFY
         M+wGMTosqaDX3qxhDcDwL3Ft2oXIv5EKqabk5+gyNgLCWIh7KorBkHr3ur4iERsdpMQM
         atLwTmkQNZt8cP0qR/2iQNkMip7ccu7fqj+h2lHz8l2ZHuAdJHODX/6i/AjMRe64tTkH
         cNddL1PI1rY8eEofIwWAFdonQPBN0c5YVO8J0IiedE3AwhkOdPDIFoUbxlofyXTjJorI
         fXoQ==
X-Gm-Message-State: APuU4Z8FyZfGQgRKk+LSlCQl98+H6DFEax7H7WkG0u9n+5Yr8KBMGbd5
	X8SRKiqkbLwUufwFs0GHVzdOeOJ7JaISvC3zcfuhI9QvJa4mUU/m6oru71oQMj+NgZxQiWaK7M3
	6CD6Uv4Z+iqs88QYkm7diN/8xS10Y3FsoucnpwZkS9Wd+uDgbxDTWtwDnAikBMPKHo04iBKxFe+
	Oj6C2OArtm6gcOvOaCHsyfWtPxOYk6+NygeJCXeEauM/Lmj1XKJp8=
X-Received: from oigs4-n1.prod.google.com ([2002:a05:6808:68c4:10b0:4e4:5217:b276])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:bc9:b0:564:3fe1:2f95 with SMTP id 5614622812f47-57a0c7c26a2mr43062005b6e.56.1796172017946;
 Tue, 01 Dec 2026 16:40:17 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:54 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-18-dmatlack@google.com>
Subject: [PATCH 17/18] selftests/liveupdate: pci: Test ARI Forwarding with pci=noari
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_164820_928267_7D77698D 
X-CRM114-Status: GOOD (  21.21  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a PCI Live Update test that boots the first kernel with pci=noari,
so that it leaves ARI Forwarding disabled on the root ports. IGB
implements ARI, so the next kernel would normally enable ARI Forwarding
on the root ports above the IGB endpoints, but it must leave it alone
on the root port above the preserved endpoint.

Add a -x option to the test so that it can also check that the next
kernel does enable ARI Forwarding on the root port above the control
endpoint, i.e. that pci=noari took effect.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 .../selftests/liveupdate/pci/luo_pci_test.c   | 35 ++++++++++++++++++-
 .../selftests/liveupdate/pci/noari.vmtest.sh  | 13 +++++++
 2 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/liveupdate/pci/noari.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
index 177562d65e64..4ee6f3a5f307 100644
--- a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
+++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
@@ -10,6 +10,10 @@
  *   -p <path>        Endpoint to preserve.
  *   -c <path>        Optional. Endpoint to bind to the test driver but not
  *                    preserve.
+ *   -x <reg>[,...]   Optional. Registers that must change across the Live
+ *                    Update on bridges above the control endpoint (and not
+ *                    above the preserved endpoint): "ari" for ARI Forwarding
+ *                    Enable.
  *   -m <bdf>         Optional device whose config space is written to mark the
  *                    phases of the test in a QEMU trace of config writes.
  *
@@ -95,6 +99,7 @@ static int nr_before;
 static const char *opt_preserve = "";
 static const char *opt_control = "";
 static const char *opt_marker = "";
+static const char *opt_control_changes = "";
 
 /* strcspn(), which nolibc lacks. */
 static size_t span_until(const char *s, const char *reject)
@@ -112,7 +117,7 @@ static int parse_args(int argc, char *argv[])
 	int stage = 1;
 	int opt;
 
-	while ((opt = getopt(argc, argv, "s:p:c:m:")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:c:x:m:")) != -1) {
 		switch (opt) {
 		case 's':
 			stage = atoi(optarg);
@@ -123,6 +128,9 @@ static int parse_args(int argc, char *argv[])
 		case 'c':
 			opt_control = optarg;
 			break;
+		case 'x':
+			opt_control_changes = optarg;
+			break;
 		case 'm':
 			opt_marker = optarg;
 			break;
@@ -480,6 +488,24 @@ static uint16_t get_status(int fd, const char *bdf)
 
 static int nr_failures;
 
+/* Whether @reg is listed in -x. */
+static bool control_changes(const char *reg)
+{
+	const char *p = opt_control_changes;
+	size_t len;
+
+	while (*p) {
+		len = span_until(p, ",");
+		if (len == strlen(reg) && !strncmp(p, reg, len))
+			return true;
+		p += len;
+		if (*p == ',')
+			p++;
+	}
+
+	return false;
+}
+
 #define check(cond, fmt, ...) do {						\
 	if (!(cond)) {								\
 		ksft_print_msg("FAIL: " fmt "\n", ##__VA_ARGS__);		\
@@ -520,6 +546,13 @@ static void check_devices(const char *when, const struct pci_snapshot *taken)
 				check(!(now.command & PCI_COMMAND_MASTER),
 				      "%s: Bus Master still enabled on control device",
 				      dev->bdf);
+			if (dev->bridge && control_changes("ari")) {
+				check(dev->pcie, "%s: Not a PCIe device", dev->bdf);
+				check(!dev->pcie ||
+				      ((now.devctl2 ^ dev->devctl2) & PCI_EXP_DEVCTL2_ARI),
+				      "%s: ARI Forwarding Enable did not change (DEVCTL2 0x%04x)",
+				      dev->bdf, now.devctl2);
+			}
 			continue;
 		}
 
diff --git a/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh b/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh
new file mode 100644
index 000000000000..f72d8add83be
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Disable ARI in the first kernel only. IGB implements ARI, so the next kernel
+# enables ARI Forwarding on the root port above the control endpoint, but must
+# adopt it (i.e. leave it disabled) on the root port above the preserved
+# endpoint.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_topology_root_ports
+
+TEST_ARGS+=(-x ari)
+TEST_CMDLINE_STAGE1="pci=noari"
-- 
2.56.1.911.g883d8bcb20-goog


