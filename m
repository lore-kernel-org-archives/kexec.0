Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698FC606A32E
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x/2nJkYL;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hX55z/lN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gu0LIhw6D/dcchGaIz3/X0Mmd3W5kZ2V4EslCoJR1YQ=; b=x/2nJkYLzx6hFIaRytrnjyRl1t
	kPbPJCGpScDazivcIzidbs+LKv14K04Q3hLLDVvdjTSXQYlxlijzohfRGa6cmzB/ruhYlB9dn4GjN
	+RXp+GZE8vCBNcKj5XokvW4T2pdd0IS76ltqZB9X+4GUJdWypcZoAmMi3za6JDBURk3pRGCcCh9Sr
	oLV/Abfe2RikTR6Hag39DDAExrTyAxCY3GqPFoedlW+2BxjTOsE6UYhqOQTWg8EDCobz+R8GfE1ur
	dXlJFYD9RlnefOYwUOAKIVEXPcMKrgtrLx5qeihBheg+9Ybh6uOZyKo8T1Uu6ck4I6OMKEmCbPHjv
	aqwdethQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOl-00000009mq0-3Llg;
	Wed, 02 Dec 2026 00:40:39 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOO-00000009m7S-2GZM
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:40:20 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-4c467e19391so17401048b6e.3
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172015; x=1796776815; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gu0LIhw6D/dcchGaIz3/X0Mmd3W5kZ2V4EslCoJR1YQ=;
        b=hX55z/lN7iO1slmRGITi9aqwzkWYdH95qTQ+t+pwf+u9aNIzPsmeYoALtI6P7oUxnU
         tQclDpCCitdv9wBANe+/KKZ0L4yKN7xbT/2ID09yn/2cPgYvgsruVrn8dnR2XnwIPP77
         GKe4Ic59wR05iqiEqNlbG35NLHlrsAwdn7DqcccGSiNib4aTJLSwMqJxJW6rzWbdiNJo
         YKD75aGgScHVVx/2/8QNH4o8yR+0ZXJ0iMTFdQ82mI4L3U6HEL4wovOJ/pbx048Kgvh8
         5IPDuLya+Q79iknN5dWG64gUFUAUbTh6e/nPXGR18OmKv+bw7ibLlAPdub5q7sRDKavJ
         FvBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172015; x=1796776815;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gu0LIhw6D/dcchGaIz3/X0Mmd3W5kZ2V4EslCoJR1YQ=;
        b=Mvz02SA4u2ujJq/FMFD2dZSiCo3JkM6ok6Bi0VhyGr5SxoBq7wRTIaxorJmvN0u2qA
         57P/b5XmjKNIz8ZGHnpN6D29zjatfY/FdYYJm9vwHaIz653YX/AxdhyAj7xSv2VyRccx
         n9clX/tye6dHEmz3/hL+mBpmsJ15njUYz7q+hsoeTdKXWe0oULBcRay+9DEMTY4Xa1eh
         4Gl8jN2M3S2fPKc8+JORiv8kssbDwm0b555SuSr4XsAiR+3BIzVlWfcX7CnObWzNnsX2
         wXU7hraFIjBPtze+AFLq2iiK6A3DlajnKvuWKB15V7j+bkMne0066IP79R47v9cg4HWr
         CUzg==
X-Gm-Message-State: APuU4Z+mfpFO7hJucvuBVmUlaX175KAnjoyPhZybctLuncDACgfwSVjB
	7uxxw5B4UvfDlR0T8/MWFbaYAlBgWYgr5Wn39Ed9FWP992y+HvAQo7rES/FIAhKYmMFzzIqRTt4
	CRcpdygvbLzmO8vVCUKI4nRnsquJwlHM1qhH2O54aJJ33ndRTPDe9zfnyolB2CJufO86dTUNCvP
	q/XdSHudNHW/S7dcPGT+RNBTDgLhBTox+BhyhO4vJxhUWms2ZZ29k=
X-Received: from ilei19-n2.prod.google.com ([2002:a05:6e02:61d3:20b0:527:6c83:1a6d])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c166:b0:523:dee6:7ae0 with SMTP id 5614622812f47-57a0be9d81emr36354074b6e.58.1796172014503;
 Tue, 01 Dec 2026 16:40:14 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:51 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-15-dmatlack@google.com>
Subject: [PATCH 14/18] selftests/liveupdate: pci: Add a test with an endpoint
 below a switch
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
X-CRM114-CacheID: sfid-20261201_164016_691799_50C74C69 
X-CRM114-Status: GOOD (  14.75  )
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

Add a PCI Live Update test that preserves an endpoint below a PCIe
switch, next to a control endpoint below another downstream port of the
same switch. The root port and the switch's upstream port are shared
between the preserved and the control endpoint, and so must be
preserved.

Add pci_switch to build switches, and pci_topology_switch for this
topology, which later tests reuse.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 .../liveupdate/pci/pci_vmtest_lib.sh          | 29 +++++++++++++++++++
 .../selftests/liveupdate/pci/switch.vmtest.sh |  8 +++++
 2 files changed, 37 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/switch.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
index 5babeb19fbc1..3038cc4ca53f 100644
--- a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
+++ b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
@@ -47,6 +47,22 @@ function pci_root_port() {
 	TEST_QEMU_ARGS+=(-device "pcie-root-port,id=$1,bus=pcie.0,addr=$2,chassis=$PCI_CHASSIS")
 }
 
+# pci_switch <id> <bus> <downstream_id>...
+#   Add a switch below <bus>, with one downstream port per <downstream_id>. The
+#   downstream ports are devices 0, 1, ... on the switch's internal bus.
+function pci_switch() {
+	local id=$1 bus=$2 i=0 dsp
+	shift 2
+
+	TEST_QEMU_ARGS+=(-device "x3130-upstream,id=$id,bus=$bus,addr=0")
+	for dsp in "$@"; do
+		PCI_CHASSIS=$((PCI_CHASSIS + 1))
+		TEST_QEMU_ARGS+=(-device
+			"xio3130-downstream,id=$dsp,bus=$id,addr=$i,chassis=$PCI_CHASSIS,slot=0")
+		i=$((i + 1))
+	done
+}
+
 # pci_igb <id> <bus> [<addr>]
 #   Add an IGB endpoint at device <addr> (default 0) on <bus>.
 function pci_igb() {
@@ -80,6 +96,19 @@ function pci_topology_root_ports() {
 	pci_control 0000:00:03.0/00.0
 }
 
+# pci_topology_switch
+#   A switch below a root port, with an endpoint to preserve and a control
+#   endpoint below different downstream ports.
+function pci_topology_switch() {
+	pci_root_port rp1 0x2
+	pci_switch sw1 rp1 dsp1 dsp2
+	pci_igb igb1 dsp1
+	pci_igb igb2 dsp2
+
+	pci_preserve 0000:00:02.0/00.0/00.0/00.0
+	pci_control 0000:00:02.0/00.0/01.0/00.0
+}
+
 function test_check() {
 	python3 "$test_dir/pci/check_cfg_trace.py" \
 		--serial "$workspace_dir/qemu.serial" --trace "$PCI_TRACE"
diff --git a/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh b/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh
new file mode 100644
index 000000000000..5b851ddf0b2b
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh
@@ -0,0 +1,8 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Preserve an endpoint below a switch, next to a control endpoint below another
+# downstream port of the same switch.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_topology_switch
-- 
2.56.1.911.g883d8bcb20-goog


