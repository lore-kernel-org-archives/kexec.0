Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4170D606A329
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GV5M5+UC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg1x2JDJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eKjWfMVwErq+CWv+uOhtq9PhZudeKWbZsA1Tih0JGZg=; b=GV5M5+UCVUG4Ku
	GEq/lHG+BR3tp4uee4peyAGtIYvFUlr542u6G99RG5yfDmQGMI9i7Rd/5EhNo7V8OFni71lwPSyf+
	i8WJcJdRweK/Yn4Jw1Aez3E241Fk0Eo3blWbV3IpcjZMFJZxLJQN8jC7KaC5KzmiQLnA6jT9Q4/kt
	Kp194GKRuX5aLnZEryukd9amOoc4+oXoIQzB3dlYx47lFF8fakuuerMJuU3Yyd1cElWG9rtrttpMO
	SfzbEE9O86Nz3/ebd2x8jj7IhrDgjOeVptZ5YbcSx9n+FyMUnSHT+IsKU9WeDMpqIWClNGPXl0hap
	UJjBYtuYKLc80XqtZNtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xco0U-00000005Wyb-2vs4;
	Sun, 13 Dec 2026 18:09:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzt-00000005W0t-0fTU;
	Sun, 13 Dec 2026 18:08:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA7624076E;
	Sun, 13 Dec 2026 18:08:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD881F00936;
	Sun, 13 Dec 2026 18:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185312;
	bh=eKjWfMVwErq+CWv+uOhtq9PhZudeKWbZsA1Tih0JGZg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kg1x2JDJOBspph10XhtHo7pMPjLPZAZagQifcGEioKFtqfGFxaO2P6RedMmpMRsUC
	 MYSQ0mI8kXTfHYodn7II4WELes2zetGU78+5p0ChpLkC6B3+D5UwekA9/5ZQY8M7Nf
	 /zyfZjxDsrw1R4pSK33ZZZ4A1UWnmmrSnQc219/ZiI+784ZwhP8pL0G0jxMmro4f1E
	 oG7DTk4ifUEjau23R6GOllAyZLwpQkHYoP392PLJw3Q+LOPfo0SFqt+8bWbmNQhLZG
	 nKtGbYaSmsMGqgtVS7rfKjL9wAwgyGg7bcDXMztoTxOFodTTLS9p4t0PAs7W5PVC3D
	 VBiG69efnJouw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 14/18] selftests/liveupdate: pci: Add a test with an
 endpoint below a switch
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-15-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-15-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527481.320979.17136994961268769105.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=566; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=V5fdaIUJjxGbkvfpz7d8Qlf8unY+M6FvWy+4bIljycM=;
 b=owEBbAKT/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8DdxDVEML3q4wbeCxHSE1JxDvlu6HdbbGAn
 Amyb+S+V8+JAjIEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAwAKCRC7dyhM23N6
 3imBD/YhFRBypt2YZGk8iela/+h+9nTa1rgEFNASBYrGglQH56grleu4omFJqF9nBTWDk2sK9Dg
 0BVjXsJ0IFI0VA/I+bxFNzYjFjb7vzQgYLbodJeKQvlrVkb19umHdbiA5UsWNWGCt8Wd7K6utTv
 CSAAHZIoG9raOWzS/neQ4KjDu34E4em97THSrgLwpsEg3WWUfFPx3T1DrhTe3U656FDCsefFN+C
 CdkyPQGvMg2eKTi4GF58Y7RS2xNDEAmPRqXJSdCoex5XyB0h+8UU3cKzVTy2UZGd8khj7qaCham
 RWyzXu8Kd/zVNsCbkbPTFIhr7gWZS/EOE2OfFOsn8qveWmso4D9I4LwEV7ElIIEhDC4eGF4WdaZ
 IJa63XX9iPu4LNcU2Kwm0GRV0Gya2cKjaaUWgnBEMSm8+wws9LnWDwNKZFP2uMgl8RtaGLcq+i8
 /0KC+O4+mVqGiwxHqTyaZypbmQezeWM9rZQWYe/3x651KzMDLv6nG+nEzntFQ03VqGw+iYK0hiC
 NsVAT1du6CmRF0VpcilxAIEDVE48bUGH9fHSohF4EUeVvfyJl3YdHE+JMOsFM0jkzkRKmGhBsyw
 GIxWbpp89dSXPk9IDpWXMmIyEzabR2PpULrxucyr3lQIgPETEj3ni90Uq4jOtsqstPw8sh001vV
 sesDkyLhxTn8e
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 00:39:51 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a PCI Live Update test that preserves an endpoint below a PCIe
> switch, next to a control endpoint below another downstream port of the
> same switch. The root port and the switch's upstream port are shared
> between the preserved and the control endpoint, and so must be
> preserved.
> 
> Add pci_switch to build switches, and pci_topology_switch for this
> topology, which later tests reuse.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


