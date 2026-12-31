Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C667606A689
	for <kexec@archiver.kernel.org>; Thu, 31 Dec 2026 14:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aSVu/26I;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTwF7vN2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZdTtHUpN9quyTgVCV/ILQip6yAswnCAn4DKQ1yjnFOY=; b=aSVu/26IvOevxzOp4f41+nFmbd
	44jZIrp5fs+s2+wpKXa2MlapufmsMdq5kYZmZ6m3oe/b9wtbCFhfvFpk5LAnVICmZhLkUsQ3IDaCI
	D7BZcPA5hst3Jw9orXoNLcEbGyKnP8aEGOjdA1qo5OSuZ+wcX/GmZLBbOUd8tQRx78i5rKWFRfZjO
	PHPwGI+FiPuSl/dSlkGJe7YIe1BNUriBZ/+WpZnsKx2TUs9/rB09JJcI+f3v1XMToiG3QNMP/FmqI
	1d1nTedHlisNhpWnAxffm2X4s+K1qAWdFIc53Qn4F/5KdsiR6QKpa7Rs0OYZ8X0k8IrZMGeF3Vm8d
	YjNiKiEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGsK-00000000Ael-0Bcf;
	Thu, 31 Dec 2026 14:11:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGsI-00000000AeZ-1TP2
	for kexec@lists.infradead.org;
	Thu, 31 Dec 2026 14:11:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4CEC860D5F;
	Thu, 31 Dec 2026 14:11:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC8E1F000DA;
	Thu, 31 Dec 2026 14:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726285;
	bh=ZdTtHUpN9quyTgVCV/ILQip6yAswnCAn4DKQ1yjnFOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HTwF7vN2WinVZ03z9Wc3ery4QPqwW2GBF3edA1SrDxtWYO/tST1BmjZuyirCd5mHs
	 79LRg80Zo7JoHVykyCVeUGPl3QboN8eWWHSMfwszb5z8p6dXSrESh1IGU/dopUd7Yx
	 1qpOusjhlw7Yio3+C04LMde0YMapMX/ArTUEbVY4Y2aEWmBcFCpxxhmXp5bUvm1fCM
	 QUqZt9qfUtdPBZyz+uZ7B5jVvHVNdHiKA9u5XFIpipeKEspr86OzaA6Wk8KdJd1lci
	 3zJgtN9zjZ28jVfGCmODWPB8+nixSDPUpK/VY33hFPS1zKH915d+9BQBAQAWENUxuk
	 P9obHXMPSaO9g==
Date: Thu, 31 Dec 2026 08:11:19 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: saravanak@kernel.org, akpm@linux-foundation.org, rppt@kernel.org,
	devicetree@vger.kernel.org, linux-mm@kvack.org, pratyush@kernel.org,
	liveupdate@lists.linux.dev, graf@amazon.com,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	baoquan.he@linux.dev
Subject: Re: [PATCH v2 3/3] of: kexec: remove stale kho properties even
 without kho support
Message-ID: <179872627904.370765.14453330656405972955.robh@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-4-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230185325.3308678-4-tatashin@kernel.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 30 Dec 2026 13:53:25 -0500, Pasha Tatashin wrote:
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
> 
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  drivers/of/kexec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


