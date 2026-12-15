Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A04A606A31D
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 19:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A1m38lI0;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P0AMuL2V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=; b=A1m38lI0S6Lbzm
	0O9VfZKkAT5m0Oxj41q2q3DRHSOzO6LB/XXlHBVnszKRvuEed0hC+c83ve+cQAye/dPvbgWTL96PV
	dABsOudR+70SnKzUsImM0sq4XfhASyu6tk1fK/6VUDC8DeOL/dTMAsGj/u7Nr3VGMmUciONJb/TPA
	+WJdDX7UY+NwIhHMgWeqBy09XF1FfCJVfOYtb6mjbvYSOYfe3FNrUTR0NY/Mq+YqwwPJKJHGCJyle
	JgJM9jaofkzsU/vBc41r0SEU6KfUi+zD8azcJRWhYaEJ4AWeJ9wvf3Hopnig/zXyzJFNW0VT2h2fz
	l/Q9PkJhb0Xfe9FKxWAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYbe-0000000BWE3-0Pzl;
	Tue, 15 Dec 2026 19:54:38 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYbb-0000000BWCt-15Oo
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 19:54:36 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso220347766b.3
        for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 11:54:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797364472; cv=none;
        d=google.com; s=arc-20260327;
        b=ebbHIhva6BPvVc6rGvkmgG42pm1TA5bUr9ypE92SDpR9e+QPvHiDZpJ2CZHMLTYZZp
         7e6KpBu+7WIA8H6Ler+7h8CjcDj0Xe+7v77tAniWa3DSocrouYKUvvQy9zm0O2U2MVay
         LTQQDoz/uWilRW6unFQ4CQagQW16grekYUMIG0fhwcS+iWiAcje+ah06xiS6hwrdb8Eh
         r47KrFG2hJZEjmTdnf/oiY/xX0bVSEViTTmA0XUo07vOLk2zRkI00vQYI9Vhp2qen6D3
         JUqhqM8G9MG2kfsyu2WwWDWgQeGkHQgnOxO0MBx5kpvJ2iqPSjxdDbrwycp1ZpIlhhqW
         5dCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        fh=Nhht4J6aHcQnFzueJIZXp5SY639dcG8LaLhGTSw9MLc=;
        b=WYqyTj2Qe/QmR5aNUiLLTRmGEIgQtOyYMUgeAZw3YEV0/sRL70OtaFpL2MM0cEZ6kE
         40g2Gx6q4ovB7CP2r8y9laG6AnB5TFlhjXE1E1+85X/JNRBhis8XZiWm/azPMu3p7Vw/
         Y8mWe1lc4aHGamfZaBOu8B1fSm0PSfiZCIx1dEOakVIQC2bgIDRjH+hIRUeE5IuC/enY
         k9g/NupYpAfuu+sw7dslR7tcLicijVvifIw4zSPNeU8B8WYx85vwXEyQ3yFv0yKtnTAc
         zWi3LWpnc13XW1PmvZ8Icja+IV0+CqsyD9AwUeTDFqw5qRN1HYV390sBJyENkdNlA8Ne
         dARQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797364472; x=1797969272; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        b=P0AMuL2VgiQs6is7fNvyCw98ieTVqI972aU5eXk8eaDCyQkpRRaL15LgoMpsxVHnOb
         54/4m1LrdH6EUHutFV0JKOFR902BQ4gw1eB31WldIM4pei1AjDJ61U8zw7LnTKERJ59p
         20SjXeAizUb6nKPLJAHL7fUlh2ofP/Ht8sJ39AiWYsZyCyqFJMtSwpI3PQQQ61BIjail
         ug5gzTtg20TTx3WZU496NmBtopJrPzyoK5YD2ID7IpipKejO5FV9G3AGffeHcUJfHB4o
         Z4q4Db3Y2DG9vuH9G5qFsLf1y8Xh2NdrCbT7dUxQJhDCCupJRz8nR6PnEDcfutXPEBPX
         jYGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364472; x=1797969272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        b=RycDVM0BXotpJSVo8miUJc+omKSvHl1y8EuIGHUkW0+w32q6A2S3PEpEuUiTyenXnF
         oYR2oTGNnojAqcD61NB2uubgSwPvPm5cN5DiIZzoT3tJLlqvkKB+LHMlFCtz9pHj0g3u
         99N+ntM/DTl3RWUrlIgllqYp6ONWDyCqUEof8MI4Us0oJy6/1OVFOUKLG1aZQ01yriKF
         wdf2s6M1Mxoow5zWHFl6uzcZtpZVHrQ3pTkwBfPf/46o1qK/5ZeozW/CIFxeAe+Vblb+
         IlXWaSlJBM6xenSysUlh5SC05ScJHzwVjsFxrFJJf654Si8mHhsdIQCaFDBwOvCO6c6l
         ABTA==
X-Forwarded-Encrypted: i=1; AL+hErE+v+O/DSz5t8Lz8nGakgUHJC5cjkJsYHiOVlOAY3R/m4Eet0MIUDABi/5NHfADFilqAUOy5A==@lists.infradead.org
X-Gm-Message-State: AB4q+uGqjiHy9w7wflzPj7R5m0cU6W2kF5VmBWB21UaVJCVwzPln1Gre
	COByHYwuobg8ho7s/gKvBhZ6tpA3AAz5GfHZmYMZh2p+R79Gps7TIScn8mbvPA12eCKzdSdkffr
	PVw6g8Sjc37aQvQmJEujXrNr0WV06xPwL0igejueM
X-Gm-Gg: AZFdTZdOu6kKJ7AH0IuvkbOonbHP2AgznFC4L0BV8RfIZqxE5iWadKAjG/mx+bDqHZf
	g0Vf33yjxJa1mpjluuD9oGk345nzUUcG+8pRsb1p9zg+X7Y7DNV1kLN3LjO2dVxDX7RCfKm/8dF
	4uN73AtO/4seLlz+xthzjxp0Kh/1HhmLVbYZl9n+m2ksmNiAnpbbepwuNqN84dsdiJl2GlL+dk8
	dE+A01kfjZ7jSLRroGJF4VEfS3vYZxe2l8MT5YkYwQtWuY0Q+JjrT1eiA3sOY2X/mhHTTlEjYzI
	L+0r8qzdf8PjwjCsYPq9Li2J8t29lzFfFMqk/OYmBIZ4U+FbwMICDdrVx6sjA1+5C1xJvmPO10x
	Se/WEuqKOPpoj+bdz+ovjC7sfrmqzB2x8/xUX/k5uBTtFlwaVv5//UV/idSA=
X-Received: by 2002:a17:907:a0c9:b0:c55:a0c9:740f with SMTP id
 a640c23a62f3a-c566e759177mr53142666b.40.1797364471746; Tue, 15 Dec 2026
 11:54:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211042352.276765-1-tatashin@kernel.org>
In-Reply-To: <20261211042352.276765-1-tatashin@kernel.org>
From: David Matlack <dmatlack@google.com>
Date: Tue, 15 Dec 2026 11:54:04 -0800
X-Gm-Features: Aa3M54qk3GAv70o9ht_6iZdOCJK7P0ANdXfLptIvIXJVK1k48zyN9hcLvDQb_Fg
Message-ID: <CALzav=ctxCAFwh8j9bLttRqg3DeMwhek6571NJiNNBjOYM9Nkw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
To: Pasha Tatashin <tatashin@kernel.org>
Cc: rppt@kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, pratyush@kernel.org, liveupdate@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_115435_319393_342E2C30 
X-CRM114-Status: UNSURE (   9.54  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 8:23=E2=80=AFPM Pasha Tatashin <tatashin@kernel.org=
> wrote:
>
> Live Update has a new mailing list at liveupdate@lists.linux.dev.
>
> Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
> MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
> UPDATE.

Will you be enabling Sashiko reviews for the new list?

