Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED26B606A688
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zg6Y7eqP;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aEAg29o7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2M4pFkIUq3m5Fnp83ium+81PBd1Q84Xa6BEogyaCatM=; b=zg6Y7eqPKTCpHoZAXEsIrK4L36
	sMqVH5+pKy2HU+qiLzxboiYN939t/0ShKYWhMYySEx9uv5VPUypUQVJk4A1pnKhdV8Ps8CIBp5X5S
	2HWmFOmH+ADYegnJT+UPYluc1xWvxmZflDbWA5br4GHXGut65rFLHFyabs3HkfQIJWcz0JY+Nqw09
	eGUeOCPMsA0vKn7YiQsJ2ruiT2cOOGHoid1182n2+ALGVFRKWWZMLhsIYRxAXuSgQEITjbAVJWd6k
	ROqxnYvl7VRE8fZUWksZ21lcw+qrLP4KCcZQ+LwxDSuLN0JxzT9WTBEYZ1SLBUfHvHUrsobX5uYS0
	OgWz6/tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOE-00000009lvV-28Q8;
	Wed, 02 Dec 2026 00:40:06 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOA-00000009lr6-3D1Q
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:40:04 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-4c467e19391so17400840b6e.3
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172001; x=1796776801; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M4pFkIUq3m5Fnp83ium+81PBd1Q84Xa6BEogyaCatM=;
        b=aEAg29o7CnUNhGfB0wtajoqAcpnyw715TzEHI8UB6nxn7ZLbBaDC3M4UxuCR3S45AF
         /Va1VqO4OBPrDrxLW0fEbLtFQ+dl82s6e3InDFNzeIbVrWe3lOzkBWOuaH5+kuRp367Y
         sCq9mtWnFKcNswJ+9B3alcdAfPI7iTiSogXbEiQwZRPnz3SLbzNwR2QC8c+TJIu1kKeq
         K9/QmEUxoXhXPbwWRHNAwy3S/V7B2hK8YtC2wGSdcRptGLoJYaE8D4JviIGp4OTpCfLD
         ZdTeKx/gR7WvMo4VLqm8FTsFoIMWzjBpkk82Uyy/aGfeuEuuYcfOvyAxg8mGeUg4hazR
         a/pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172001; x=1796776801;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2M4pFkIUq3m5Fnp83ium+81PBd1Q84Xa6BEogyaCatM=;
        b=PePs6X/vk05rRQWyU+9R2f5NdFB0FTXqxkRGaSpqj21ED6D2gxhxcGa363isT4iXTm
         bhdMymZSMc128C9GLsMEQeoIhrbiD5QSqhVem2FQHHPVz61auYC288MlgopjTY5JcRCj
         v6iO6VBE2COnMoAvG28ZEVtMKYZdcaK3POkj3GwBtBEi8kPxMRNrWgwf7cT0oqG9JwBb
         oFnKbuqVPAm0LuTBrOyMdtF0zP928aHONIoMqpQvoRzYHFD31ZvKfLDMdNNTeiPyrifH
         LYKvp9sLk3BZT7jYuJrLanNlEeI+Ehb4/TJANKDjn8vShGrKOy092QQFKfYEqO0vY0lh
         KVmw==
X-Gm-Message-State: APuU4Z9M0czKYQY+ads5B8RgDJBtmFZvtn9mk2ZcXa4C1ZBDVa28mb09
	xf0P/dUh/wag9vHJ3KRAFoCATfmLhuEbanMM23ETb5dSswO2CQluVtA3DuDReCYlrGNJQmS1SSI
	IeJILBW2jAyggVj/lo9zXDtbYG9SLpfBme9i7gA7X1fgrTGUIN+XshmnabdKjir/eJSWhTpCQRf
	3FDJ7NHJH+wWDiuTnQHAUcDeTp4D66BY87bSC6rzvFhs/FOvf0Zhw=
X-Received: from iocow9-n2.prod.google.com ([2002:a05:6602:c5c9:20b0:9e3:2593:86f9])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:16a1:b0:572:d0fb:ae64 with SMTP id 5614622812f47-57a0bb6f16fmr38049527b6e.54.1796172000719;
 Tue, 01 Dec 2026 16:40:00 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:39 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-3-dmatlack@google.com>
Subject: [PATCH 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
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
X-CRM114-CacheID: sfid-20261201_164002_821207_4DB42A88 
X-CRM114-Status: UNSURE (   9.51  )
X-CRM114-Notice: Please train this message.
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

Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
run-vmtests.sh reports it as skipped rather than passed.

skip() exits with KSFT_SKIP, but the EXIT trap then calls
ktap_finished(), which exits with KSFT_PASS since every planned test
either passed or was skipped.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 70a8d978077a..6cbee44cd27e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -50,12 +50,20 @@ EOF
 }
 
 function cleanup() {
+	local exit_code=$?
+
 	if [ "$KEEP_WORKSPACE" -eq 1 ]; then
 		echo "# Workspace preserved at: $workspace_dir"
 	else
 		rm -fr "$workspace_dir"
 	fi
 
+	# ktap_finished() exits with KSFT_PASS for skipped tests
+	if [ "$exit_code" -eq "$KSFT_SKIP" ]; then
+		ktap_print_totals
+		exit "$KSFT_SKIP"
+	fi
+
 	ktap_finished
 }
 
-- 
2.56.1.911.g883d8bcb20-goog


