Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA70606A32C
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 02:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=av+e+b1U;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lB8Lz/oJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8pXI14Gc0eWGJNaRar5F3hdPGpQBvkm58CTIBMwDUQQ=; b=av+e+b1U5s+7z+
	Oz2vLV6KVNaBzi5Q44WJUqDU689AJVX5HLEb1YdKPQ/qzCb1PBqUPYD9ndOsdDYbglJzMTMnJcv1u
	kO/ztZ/XvYgLvz9QaYFkKNPfE8bcfa0BxFQExCEdd0+398wJ171IAZwkW/R3F91M6wYVIfsb4zuNa
	c1B1+B0pdgF5M1pYlt/pwCdKx6J/I4wI7otAcgwtV2GnVpCKTfqvAWRXdu0IOcHYYuM+/Cb4mY++R
	qbdZ7SQqGzvuUvoGT8nfifEdkscOQdEBHSrsik5oNHFnKy+SSKsozoI4SRcMFX8lyD7pMm898xVKU
	M/rKIJbHWr5IHkijhJVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwQj-0000000DDTz-2FGT;
	Thu, 03 Dec 2026 02:20:17 +0000
Received: from out-51.mta1.migadu.com ([2001:41d0:203:375::33] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwQg-0000000DDGR-1HHe
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 02:20:16 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=8pXI14Gc0eWGJNaRar5F3hdPGpQBvkm58CTIBMwDUQQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796264407; v=1; x=1796869207;
 b=lB8Lz/oJecUdeQUwFf9wuRdjpkQVCQLZ69WSQoTRMRNYUI0NHSV1ALHeTUYyh0IXVoY7hDZp
 rDye1N9Z6iDgxF6guqZT2SiSc+FPz0cBIcr/WDQY0XcN4I62ndZnG+g87i9maiMJNEF2u3na044
 P/YPbAFY1z3Xjx8rnKOXLYHY=
X-Envelope-To: kexec@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id d28ef897923103f2;
	Thu, 03 Dec 2026 02:20:04 +0000
X-Mizu-Trace-ID: d28ef897923103f2
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: rppt@kernel.org
Cc: pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	chenhuacai@kernel.org,
	ardb@kernel.org,
	shuah@kernel.org,
	ilias.apalodimas@linaro.org,
	akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	ruirui.yang@linux.dev,
	guodongtai@kylinos.cn,
	kernel@xen0n.name,
	graf@amazon.com,
	liukexin@kylinos.cn,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-efi@vger.kernel.org
Subject: Re: [PATCH v6 4/8] kho: Add kho_disable()
Date: Wed,  2 Dec 2026 18:19:43 -0800
Message-ID: <20261203021944.11381-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aux8MKSzObmqUBta@kernel.org>
References: <aux8MKSzObmqUBta@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_182014_651252_1A1AE2C3 
X-CRM114-Status: GOOD (  10.00  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Sorry for the late reply.

On Thu, Nov 05, 2026 at 02:53:04PM +0200, Mike Rapoport wrote:
> The idea behind KHO and liveupdate is that the system uses kexec + KHO for
> reboots after the cold boot unless a new cold reboot is a must.
>
> Doing one yes, one no, breaks that assumption.
>
> I don't like a global kho_disable() API. It's ambiguous and fragile.

I see, thanks for explaining. I'd like to keep the design simple too,
so I will drop kho_disable() in v7.

The table is only missing if the cold-boot kernel did not install it.
For that case, kho_fill_kimage() on LoongArch would return -EOPNOTSUPP,
so kexec_file_load() fails at load time instead of KHO being turned off
at boot.

Thanks,
George

