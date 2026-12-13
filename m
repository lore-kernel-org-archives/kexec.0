Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133E6606A31D
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sXiOkMDS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkNI63hL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ajudFkrtQx+/RVtqR9kYMowKbzFiKtlEtm8E0ozraw4=; b=sXiOkMDSGvQsjM
	iQ01G/EvuCd8oTZTS4X1n9dk6K7u94qFwCoD2vLNhu0uIvT8L0BzzOtQIX78M10BkfGeB50jiE97b
	uukvy66m+64yRuZwESCdof/EVEAhgZ/S1zthJwfIVv3Xb/yth8llEPZ1wbXwWF1kp0EuU1rsvMjR3
	ki7TBrDURmO3gtFjwBzvDgRl42i5k6+fW3fj0T/10NdsS39ORd0Ief/2hKLOZSvbx5ENrstEpMURd
	6nPxuacyjwkLqhvSSo6/esmAGSEOxL9t3kudhOFDu5duYp8czmt/uJFHa2AjUfjxKAmEd5cH68W9A
	eVv67NwpaHIoQ8wdEDQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xco0S-00000005WuQ-1LiI;
	Sun, 13 Dec 2026 18:09:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzp-00000005Vx2-2ILD;
	Sun, 13 Dec 2026 18:08:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 48ED041237;
	Sun, 13 Dec 2026 18:08:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F38F1F01579;
	Sun, 13 Dec 2026 18:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185309;
	bh=ajudFkrtQx+/RVtqR9kYMowKbzFiKtlEtm8E0ozraw4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=AkNI63hLWhm80M5WoiiWSzG2MUO/GF/dUfwFloq+NOChS+65L7Vc0IMTydCSq7Fdu
	 A4r86RwmxyvQSIjw56oeQvkG1Ax7gXuPrXLiT6RoPJ2hnJSSfdZTIdElr6JlL9vd6W
	 1SKBq+Nbw34vP2TETwCdc91aS3bREv3CHMnina2jyaLhRs7ai9zrjgCXGIqDk7u/1S
	 8pJEhGv4sqJZDvrOuBL2/FK5kgWx1C/apyyHGKTcwu7qshBAojcPgFX8WHfQURq2pJ
	 LnO4ym67ryqzknkFNDqauLhhCLEHjpKqahLLAhX5L/gr/9ja81TDE1GZLFUKTRQqgu
	 mJ4/LrtPm55Zw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 12/18] selftests/liveupdate: pci: Check PCI config
 writes with QEMU tracing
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
In-Reply-To: <20261202003955.3607156-13-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-13-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527479.320979.13359780804330989617.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=727; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=FOlKWdOtCIjPyOyQHWekx9qEpkd3b/Twv7pJG68N4iQ=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8CWF7Wirj426OKKlVfXtoP2Ui3n3us+KCKA
 TKRaochFlmJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAgAKCRC7dyhM23N6
 3jeoEACV+c0cYBo7zqosV7u3ITDi3BEBS5xYOxEMUiJMobR6sPebspFagw8NUr6icV9Ja/GVjec
 ruGN/z1C5dpWd0PR9LIK49tM/RK0j6+eKjjtE0B09nfg+rAuPbTXK4K0BmnhJ9t/65cXExQtGzC
 TgTP6ulaacyT4ag4aBp/+qIqrQgKhExER+5j/p8W7k1JGV+yBnnEJ+l1qqy5IGp3apJdrUSdlW/
 dibexz22h8TTtvqT/AYMHimOIA9IP+Hrg8gHyFcoeUrC5RrkJRrx4rwrF7wTLJ9dIrzZyJHa5ox
 Jbg5zR+zr645NUUFHmGrWlYUfXd4bBotXOliXx6RtbQIQfkgBYMOVLqT3UFoHhKjcWvoLx0GFmF
 xBmDwl3VhLWgCr6VWnhT1EC6Oi4dJQjYPeCmF3l2aOctrpzL2LcipgijMk6/ZPttn1I2g4wFG01
 nBE3o5l6qGn8JwZLbj8nL4A5vHmpcoqq1ZOoVekA6ikvDevMoZRa1seN4eNnvvKZKBf9q3nnnZN
 6jM4NwqRj5DH5a+YO8YQmHPz4wVlG1UvXeNfKsWVhZYBRi8zsabKJVJEqZp0P2h38zczSakhb3x
 sqoFvCBwNcfoHsJe7EdsNITTl62DMHCv9n80Mdc7ShkgXXaunpZQvBK6pkC3k5QQwIMeIN6fKHK
 yQnWiAIPNqe67pw==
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

On Wed, 02 Dec 2026 00:39:49 +0000, David Matlack <dmatlack@google.com> wrote:
> Trace PCI config writes in QEMU, and check that none of them disrupts a
> preserved device, or a bridge above it, between the end of stage 1 and
> the end of stage 2, i.e. while the previous kernel shuts down, the next
> kernel enumerates PCI, and the test driver probes and finishes the
> device.
> 
> The checks in the next kernel only see the end state. The trace also
> catches transient changes, e.g. Bus Master Enable being cleared and set
> again, and resets that leave no trace in the end state, e.g. a
> Secondary Bus Reset or Function Level Reset.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


