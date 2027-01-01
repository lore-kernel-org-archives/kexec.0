Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C30606A698
	for <kexec@archiver.kernel.org>; Fri,  1 Jan 2027 04:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3tLYkH0j;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HXXZwyi1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=; b=3tLYkH0jIPiBK6
	9ZO4Kpi6VVcELxAL1rblgPKJCVmv3O1YfLzrymZN9HjpGcsqrp0Me+vrV5ZTvhBdyrm0pTHNd3l1J
	1huXYgeqG6KmPxrJtLU/P6L+rZ2hQHSuM4GsT9cQJ9CJnfymskahCyMRzb2WSMKAGD70P6LOtkV0o
	1U7i6Xl67gRlNq2J8gY2tk0rfUOkvI4+1rLWue9a3YhkcsZMHQi8/J0qpydFwiO72Sf4yyX2mtXMb
	oBzhlwXLeGneJGgPvhlRfsYBuOuRjhw6w/odoxzbpgMUB7+fx1BcIszd3BKm2MfyJikl1EDbseJq0
	07nt38F/Iq8QSuG/XdJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjUIv-00000000sSE-1sJK;
	Fri, 01 Jan 2027 04:31:49 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjUIt-00000000sRn-0cGT
	for kexec@lists.infradead.org;
	Fri, 01 Jan 2027 04:31:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798777905;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
	b=HXXZwyi14D4i4CsyV52ootqkiX4U64Akpfzm87H38AIzt9Ep08tpzVEAS13HVN/q7f0xRM
	pExibNzFTk9mXK5qgkqW3svkxuXIgWfKWrLKsZ41Z7Oyo1iScnbpSyLCG/h/tVLPy5q+Eb
	xKoFPeo9I+M7MRaMOLrUsae8Uxr2+KA=
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-355-rrR6lbxGMkSpsLQckD3baw-1; Fri, 1 Jan 2027 04:31:43 +0000
X-MC-Unique: rrR6lbxGMkSpsLQckD3baw-1
X-Mimecast-MFC-AGG-ID: rrR6lbxGMkSpsLQckD3baw_1798777902
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so5264965a91.3
        for <kexec@lists.infradead.org>; Thu, 31 Dec 2026 20:31:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798777902; x=1799382702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
        b=q3Q+Tb8w5uEnZ/bhHl3NLu1dqtEg2ApDEx2+asuJWhwj0V2//0Xo5ymL7sVjQIzv9E
         XloSWgT4jdEPgSzl9uiwXyIJzG3DVCoUbryUtTNxNZGJ9J34Q4auK3ghplTOfln5O6eG
         IbnAnasayZXI3PQI7N8e51o/QAtuPJYcmTFj00AVWLw8fdTUpJSsRntio3Yw5L8H7Ftw
         ESUb2oHp7VB6ENaDFJR8tPw28rk8W2mkb9JnRXX1SHvRJayOqX1Y7TI/8D0aIeu/qM2/
         j1mQnvjv68O8GBA43c6rkMmkD04UbUWcE71ei7YzpSA8L4AysFdxTzQ0WjArqlKYQm3Y
         keeg==
X-Forwarded-Encrypted: i=1; AL+hErGHJrv5b8/CCG4GOgQk9/pD/zZux6pwMJCyqFnfsvpaQri1y/wmRj6su4wRi9PWn88Mr2X/ow==@lists.infradead.org
X-Gm-Message-State: AB4q+uH3YLgXqUot5E8nbrD40KekPapuYM3dzH+smedvnFEQgZVVkM9B
	0Jcmc6lkh3rG5+HYuKigCyojI0IbeONUIKXr5oGCzdZfNFDj7R9wHa3m/KWg7bebOCJ2tyoU3cw
	O+ww+6JLLe4CAd9ZTaWDcEzj50uPNoiddqY9/IjWxiOFb+NZ41aVvUguDswnUhQ==
X-Gm-Gg: AZFdTZcLPbzo8oGUnq6CD5AAFc2aFpYGb3rN7ERDbcG7GYGx/LsQnf2n5DSClrPExKu
	ZC3y2/mAiJmOwbfZsvmBXvwmzKIjFPAsVn6fT5wcFAD9X+B8cUKJM+NERfIoLUQkDa5y655h4hY
	yflDb948lsyk1oq7XbuPA7vay9S50f1EtmOLYkacHihYOF6DA9z2KlcPwSsVXd5aFgSP/yp2K4o
	zCmG27GxUHroM8iYAz9gFbmb0wAUKI20Ejxqgo1tj/PgAI4X94raLUyhMQokmy+TKxq9wjCArAY
	9sqx2TD6j6XR4XsONC0A5VHQ7rgebHKFX7yecG8A5MC3G7/iuvuNKxRvdZME3VGceTH5uYPLR3Q
	oYVReGSkHhZikMR/SIrYlRJvuwQbJcYIPj/tfqPBwWXAuCeLUuMMshaD89UCLCMVLJVsRR17hPC
	JXKPAUFcDpww9naojDbhVzy8UGf/pYFy7mamzhiMSZi/ZG0YDnpckg9Q==
X-Received: by 2002:a17:90b:4a12:b0:3b9:c457:2c98 with SMTP id 98e67ed59e1d1-3bbbaeb5609mr23949395a91.5.1798777902297;
        Thu, 31 Dec 2026 20:31:42 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:c457:2c98 with SMTP id 98e67ed59e1d1-3bbbaeb5609mr23949380a91.5.1798777901815;
        Thu, 31 Dec 2026 20:31:41 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:a412:b717:4b37:5af0? ([2401:4900:1cc5:c01a:a412:b717:4b37:5af0])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bd26279561sm2931960a91.11.2026.12.31.20.31.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 20:31:41 -0800 (PST)
Message-ID: <d22cd967-3b61-48a2-a406-fe9a3a7e365f@redhat.com>
Date: Fri, 1 Jan 2027 10:01:30 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org,
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org,
 saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, liveupdate@lists.linux.dev
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-2-tatashin@kernel.org>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261230185325.3308678-2-tatashin@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: kG9yiPrOUJmfGYSp2ohAAdnk06pW9kvZf37Zo2M8fHg_1798777902
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_203147_262073_2203E45C 
X-CRM114-Status: GOOD (  23.32  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

On 31/12/26 12:23 am, Pasha Tatashin wrote:
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
> 
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
> 
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/liveupdate/kho_core.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e604..0c7dd2e9dbb9 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -1176,7 +1176,7 @@ void kho_remove_subtree(void *blob)
>  		if (!val || len != sizeof(phys_addr_t))
>  			continue;
>  
> -		if ((phys_addr_t)*val == target_phys) {
> +		if ((phys_addr_t)get_unaligned(val) == target_phys) {
This fix for the reader makes sense to me for old FDTs already in
memory, and AFAICT it's the only thing that can help there.

What I wasn't sure about - unless I'm misreading kho_add_subtree() -
is that the writer still creates that same 20-byte stride. So a new
kernel writing this layout to an old kernel that doesn't have the
reader fix would still hit the misaligned load on the old side, IIUC.

I know a producer-only fix can't help already-persisted state, but
FWIW keeping your consumer fix and also making the writer emit a
small dummy property in between (or otherwise ensure 8-byte alignment
for the second value) would give us coverage for new->old as well;
otherwise please note the limitation for updates.

If there's history for why we keep the layout as-is, please let me
know and I'm happy to drop this.

Thanks for the series.
>  			fdt_del_node(root_fdt, off);
>  			kho_debugfs_blob_remove(&kho_out.dbg, blob);
>  			break;
> @@ -1717,7 +1717,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
>  	if (!val || len != sizeof(*val))
>  		return -EINVAL;
>  
> -	*phys = (phys_addr_t)*val;
> +	*phys = (phys_addr_t)get_unaligned(val);
>  
>  	val = fdt_getprop(fdt, offset, KHO_SUB_TREE_SIZE_PROP_NAME, &len);
>  	if (!val || len != sizeof(*val)) {
> @@ -1727,7 +1727,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
>  	}
>  
>  	if (size)
> -		*size = (size_t)*val;
> +		*size = (size_t)get_unaligned(val);
>  
>  	return 0;
>  }

-- 
Regards,
Mukesh Pilaniya


