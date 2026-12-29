Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A351B606A683
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 22:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XXavySwj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZoLr5st
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BrzZZkITI27NqvnpjjL5ORGuKOAM1Wu5b9Xv2s3WRfY=; b=XXavySwj6QHu+b
	GTWTEA4v2HrZcU2Ln/pZvx6opmlDo6b0/Fd43tRg0kgsWZFgaENQLx20LyFZbXhQrxHB50X9Q5hk9
	1Cp18qjWXwBJUSwH5lwUZ3sjqzw1PAiTt2nKhpXy9biNUUmZVlGfYG6EIF4xmrR8UdwN3DzNCC/4Y
	vsutUs20k1aE+nIf/pd7Z+uldh5K0S4Dsi/7KS1afb0P1ZeF9FJDEX+kGrB7A6wcjm3U8mhrRjQam
	on1KEDqTUpZ9z9a26VdbGHAUYmVEXv4F3wAXrk/cFnwqus5fHzbUN0asKbCucVvjsGDxrHATbJ/hy
	E3rqbwGA4sNtEgsFlnng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifTp-00000004goL-1Q2T;
	Tue, 29 Dec 2026 22:15:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifTn-00000004go7-14Vk
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 22:15:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C1B641A2F;
	Tue, 29 Dec 2026 22:15:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C311F000D9;
	Tue, 29 Dec 2026 22:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798582538;
	bh=BrzZZkITI27NqvnpjjL5ORGuKOAM1Wu5b9Xv2s3WRfY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=dZoLr5stsOpT+1qq0HbsRIRpSU2EZ5DU+JVZg7uonRkJHsaECJU6HR3SXTf+SpBwl
	 aU4Oih/LldlAaQGl+AS+pBYNjWvlgzN0pU+3vjcCx/cPe0710WWdjtgYbmw/68FMeH
	 fGtwy0ykCFvcIkqAsmLmuKyaq+svA/MpYNh4HEztFyStKzIbfHLW4gn6HPYn1jjSYT
	 yk1GkFXp6H6kUWXhnqZQbc4WmkhpFcVeoo8LGU1yA1DhS0y0nCLScxyYq80HbhEWOW
	 UiYRkL45AAKaIKsROj0rVDtFJjOnPNpVcxoOMbgw9JzyS05ZjDlIKjxcb4++AVLxrf
	 cveKV/bdJcZQw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 3/3] of: kexec: remove stale kho properties even
 without kho support
From: Pasha Tatashin <tatashin@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, 
 saravanak@kernel.org, devicetree@vger.kernel.org, graf@amazon.com, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev
In-Reply-To: <azIoNZnFL0y9UY8b@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-4-tatashin@kernel.org>
 <azIoNZnFL0y9UY8b@kernel.org>
Date: Tue, 29 Dec 2026 17:15:36 -0500
Message-Id: <179858253622.942462.8368755536360971250.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1747; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=22r9E19bApsh13VbtJUIYQ1qzWKvJKWlNPwojneAz/g=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNDEIJ7wCRCuaAeHudzxUfiXut58WDdUu+FKlZ
 4JQAX+jbP2JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazQxCAAKCRC7dyhM23N6
 3l+DD/oDKzRf2JiH1iRQerzH2kxCN0zFKOQqt3L3fS6MJbrOtojx2PhdpWTcg9XmV2WAsLrmaLJ
 9iKir2U+HUE+IYfOSTRxOZQp6TGQKAaA7DkbN1wta2LKAxBP7cC5I3o/FtteX/x68k2QWHhEaC5
 p456uG5IDMTE3DztqRFlYioV/f4LZw+SmesymvJ1t2WfHCAvcICcbS2790ZFh8ZqcXpqZSkch2k
 dSUrx8WPIHAuqqca7AgPtmoLWGSDpU570NDr3vMNaTp8RyIYxtyttSyrJ8P8HLLmCxNJ2P7NbQr
 34Jf489CrlypiIkp/ZalqaXoMVc7xV7+0EBcZHh6tqiPViIz6o9FvrHKds/yDOQyLzLzOzD0hSk
 zhWQSitlKhvy+Vh2OyWUiqGBIduL5lWqaOJe2AM8CVlvdXsYck0gXxx1kur3jrFEit/6A+e7kJT
 SwK90IMwtKpu3xJy1vz+5/hibcpqyYI7zxjuX1Irl8/TdaDFkLIidYb10mQ1SFZskSXAMWpzmmt
 eq7hOPP0DIpcP0o38u9ljIDGZijabLIeHBHuVB/OY/HH6kEV7j7QEIpTp+jE7dGSrsbehm7AJu4
 4fFrHtKOD5CSr+IOH4nRQjZXXxmCSEB/AdEIeVBcuqCDQI7PJbt3ETZ6V9kjZz/j1xrf5T5/cD1
 R6iC9MMRLXBWSEA==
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-28 11:13:25+02:00, Mike Rapoport wrote:
> On Thu, Dec 24, 2026 at 05:29:38PM -0500, Pasha Tatashin wrote:
> 
> > A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> > properties in /chosen and can reuse the memory they describe. On the
> > next kexec it copies its boot FDT, but the code that removes those
> > properties is compiled out. A third kernel with kho enabled can then
> > try to revive state at addresses that no longer belong to the handover.
> > 
> > Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> > new properties only when the current kernel supplies a handover.
> > 
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  drivers/of/kexec.c | 4 +---
> >  1 file changed, 1 insertion(+), 3 deletions(-)
> > 
> > diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> > index bb4e0d9bfd38..2c5e1edc1ed1 100644
> > --- a/drivers/of/kexec.c
> > +++ b/drivers/of/kexec.c
> > @@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
> >  static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
> >  {
> >  	int ret = 0;
> > -#ifdef CONFIG_KEXEC_HANDOVER
> >  	phys_addr_t fdt_mem = 0;
> >  	phys_addr_t fdt_len = 0;
> >  	phys_addr_t bootmem_arr = 0;
> > @@ -271,7 +270,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
> >  	if (ret && ret != -FDT_ERR_NOTFOUND)
> >  		return ret;
> >  
> > -	if (!image->kho.fdt || !image->kho.bootmem)
> > +	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER) || !image->kho.fdt || !image->kho.bootmem)
> 
> Can the new case go as a separate if? Would be a tad more readable.

Sure, I will send a v2.

-- 
Pasha


