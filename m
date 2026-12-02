Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3A6606A32E
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HdWNTapt;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lhgtjyQS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n8r4RxoBw4kV4HZGfICQqer1Y8C7P6dL9OSLBqmRieg=; b=HdWNTaptouJejrAD4BE5NJfvhp
	oxQ2Y9FKNcN0xfxLyo3S4Pw/4lBu06Wt74S5JCCl8BEPSTH9NeQX2sm+EktgTEP65jRowzOrenf/i
	ebvG/7l+fGizryTJS6mqYzfL5lP+Q+FJpLYrexpmFbI8fg7F4kTLaPbErAe6t4Q61d1tL/VSwVKjN
	6bSLctsEOn8oLw9x1cIyMCJEdg+0ts9ORjOaw0WANQYnwfIBowgnWBbOX4uTjPjKuzYXktLXtYNHM
	/twwubji3Nhf7s3QoelSZFrJ+RASPgOAfgRK01En5aWqpd7MVBeMSZHLHjkn1AgiVZxjN/MCVEtkq
	0VXLZ+1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOp-00000009mz3-32M8;
	Wed, 02 Dec 2026 00:40:43 +0000
Received: from mail-oi1-f199.google.com ([209.85.167.199])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOR-00000009mDh-2TVt
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:40:22 +0000
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-574ae6cc614so10992616b6e.1
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172017; x=1796776817; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n8r4RxoBw4kV4HZGfICQqer1Y8C7P6dL9OSLBqmRieg=;
        b=lhgtjyQSB4KeXMg4vwSX53wmPKr1DkdN+MosGtaYyWZcw66syw/Gop60yrv5jBvaoY
         oz4hLbt5g86VSHXkCCqKXxGn6dpKuI/oYH8KDUFglZoMwn0Bqi0+TThQQ68Q93cM/ZI5
         GqmGIm2LOAqysxjwkra8YVkoLrPa7ujqo7LIP3VE1/yDCNGZnGtrf2xJSp+IbraNaxtW
         ZiFFIr+5iShkO4PA2nOTk9TROL3pTDf3BojrskbLD0onKjLt6LCNaVBb1e7BRzLP0Lp0
         x9mOtl1KOcVyFaSiJAqqj54axZGsBPPBt7deKhKoMzdg6+NgD/Qi+H1uCmKoekVmgFGE
         lzUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172017; x=1796776817;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8r4RxoBw4kV4HZGfICQqer1Y8C7P6dL9OSLBqmRieg=;
        b=fz1k1SquWxf5G1kQ1bm7opiXfzQsL5WfwzAvERIVbOArPFxIt6B72UXQxS9V+dJqb0
         Kj5kaJ9jJ/t3KkyTrlvi/T+iEA5nRaSe7bDgoRfpFvHE0opyZoOD80QEqXH8xp4oBgTh
         S1w1zpG6g8Bjrh5F77KSgcDN0ORF9M2iG3DOss+3em9HUoTYXHZ2cfUoauxcol21B6ez
         u7SyyGT8dse04RKIcvf+yzJoyepHNVbbk1eLuRfnmuuMR2LsxV7YgyQyVThj0iPPKR5a
         NzATKYfXJbuJiA1sgs6T8kvZ+ySuihiposeAUVslJk2Bjtk6UhP7xfNwwM3FxMoC0UVY
         hBeA==
X-Gm-Message-State: APuU4Z/wNa8ssKCWB+SlA8XIFdA+2/NAxrvcP98NY+z41yJye1d5/ATn
	/yJO3F1yp61wPfQnuDHm9lfMTe5fExxePbFZ9aufYea7Sz/Q6IFkz7l6ubLmo29t+hvO2pIw29m
	EVxrayYpdy70X6HITC3LNsKDoVTaRRhCvuwItuJVzpYJEO3jh1op+IpKFBkszvZ59J/QsYzFV4O
	tlsTyaGaOGdCrezECpJcSYvIBUlDIcnjqoT7A6SzcaNSerqsSD8rg=
X-Received: from ila10-n1.prod.google.com ([2002:a05:6e02:520a:10b0:544:45eb:2ab])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2f1b:b0:574:4cef:ddbd with SMTP id 5614622812f47-5797dc9bd45mr31218089b6e.39.1796172016825;
 Tue, 01 Dec 2026 16:40:16 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:53 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-17-dmatlack@google.com>
Subject: [PATCH 16/18] selftests/liveupdate: pci: Test bus numbers with pci=hpbussize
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
X-CRM114-CacheID: sfid-20261201_164019_783696_17F3B91A 
X-CRM114-Status: GOOD (  14.18  )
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

Add a PCI Live Update test that boots the next kernel with
pci=hpbussize=16, which makes it reserve extra bus numbers below
hotplug bridges, such as QEMU's PCIe ports.

Reassigning bus numbers with the same settings as the first kernel
produces the same numbers again, so only the trace check would catch a
next kernel that fails to keep them. With hpbussize=16 the reassigned
numbers differ, so the checks in the next kernel catch it too. The test
uses the switch topology.

On x86, also pass pci=assign-busses so that the next kernel reassigns
bus numbers. The generic host bridge driver used on arm64 and riscv64
always does.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 .../liveupdate/pci/hpbussize.vmtest.sh          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
new file mode 100644
index 000000000000..423fdbde99c1
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Ask the next kernel to reserve extra bus numbers below hotplug bridges, which
+# would change the bus numbers of bridges above a preserved endpoint if they
+# were reassigned.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_topology_switch
+
+# The generic host bridge driver used on arm64 and riscv64 reassigns all bus
+# numbers, but x86 must be asked to.
+if [[ "$arch" == "x86" ]]; then
+	TEST_CMDLINE_STAGE2="pci=assign-busses,hpbussize=16"
+else
+	TEST_CMDLINE_STAGE2="pci=hpbussize=16"
+fi
-- 
2.56.1.911.g883d8bcb20-goog


